import 'package:auraschool/app_configs/app_routes.dart';
import 'package:auraschool/app_configs/consts.dart';
import 'package:auraschool/routes/app_router.dart';
import 'package:auraschool/themes/apptheme.dart';
import 'package:auraschool/ui/components/bottom_navigation_menu.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Slut router is a custom made router library
    SlutRouter.registerRoutes(AppRoutes.routesMap);
    SlutRouter.setOnRouteChangedCallback(() {
      var currentRoute = Get.currentRoute;

      NavController.setCurrentIndex(NavController.getRoutesIndex(currentRoute));
    });

    SlutRouter.init();

    return GetMaterialApp(
      title: APPLICATION_TITLE,
      theme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      getPages: SlutRouter.pages,
      initialRoute: AppRoutes.LOGIN,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
