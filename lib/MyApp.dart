import 'package:flutter/material.dart';

//  THis is a custom wrapper for my app which will wrap the drawer, bottom navigation bar and other presistent widgets
// Will use the getx obx for the state management
class MyApp extends StatelessWidget {
  final Widget child;
  final String? title;
  final bool? showDrawer;
  final bool? showBottomNav;

  const MyApp({
    super.key,
    required this.child,
    this.title,
    this.showDrawer = true,
    this.showBottomNav = true,
  });

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 600;
    return Scaffold(
      appBar: title != null ? AppBar(title: Text(title!)) : null,
      // drawer: (showDrawer ?? true) ? (isWide ? null : const AppDrawer()) : null,
      body: child,
      // bottomNavigationBar: (showBottomNav ?? true) ? AppBottomBar() : null,
    );
  }
}
