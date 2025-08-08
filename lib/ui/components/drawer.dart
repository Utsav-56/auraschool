import 'package:auraschool/ui/components/bottom_navigation_menu.dart';
import 'package:flutter/material.dart';

class DrawerController {
  static final drawerItems = {
    "header": [
      UserAccountsDrawerHeader(
        accountName: Text("John Doe"),
        accountEmail: Text("john.doe@example.com"),
        currentAccountPicture: CircleAvatar(child: Icon(Icons.person)),
      ),
    ],
    "body": [BottomNavController.getDrawerItems()],
    "footer": [
      ListTile(
        leading: Icon(Icons.logout),
        title: Text("Logout"),
        onTap: () {
          // Handle logout
        },
      ),
    ],
  };

  // Return a drawer to be used in the app
  static Widget getDrawer() {
    return Drawer(
      child: Column(
        children: [
          ...drawerItems["header"]!,
          Divider(),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [...drawerItems["body"]!],
            ),
          ),
          Divider(),
          ...drawerItems["footer"]!,
        ],
      ),
    );
  }
}

class MyAppDrawer extends StatefulWidget {
  const MyAppDrawer({super.key});

  @override
  State<MyAppDrawer> createState() => _MyAppDrawerState();
}

class _MyAppDrawerState extends State<MyAppDrawer> {
  @override
  Widget build(BuildContext context) {
    return DrawerController.getDrawer();
  }
}
