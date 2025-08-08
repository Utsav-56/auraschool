import 'package:auraschool/ui/components/bottom_navigation_menu.dart';
import 'package:auraschool/ui/components/drawer.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Placeholder(),
      bottomNavigationBar: MyBottomNavBar(),
      drawer: MyAppDrawer(),
    );
  }
}
