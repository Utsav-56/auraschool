import 'package:auraschool/app_configs/app_routes.dart';
import 'package:auraschool/routes/app_router.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyBottomNavItemModel {
  final String title;
  final Widget icon;
  final String routeName;
  final void Function()? onTap;

  MyBottomNavItemModel({
    required this.title,
    required this.icon,
    required this.routeName,
    this.onTap,
  });
}

class BottomNavController {
  static final List<MyBottomNavItemModel> navItems = [
    MyBottomNavItemModel(
      title: 'Home',
      icon: const Icon(Icons.home),
      routeName: AppRoutes.HOME,
    ),
    MyBottomNavItemModel(
      title: 'Business',
      icon: const Icon(Icons.business),
      routeName: AppRoutes.HOME,
    ),
    MyBottomNavItemModel(
      title: 'School',
      icon: const Icon(Icons.school),
      routeName: AppRoutes.HOME,
    ),
  ];

  static var currentIndex = 0.obs;

  static void onItemClicked(int index) {
    print("$index clicked in Bottom nav bar");
    currentIndex.value = index;
    SlutRouter.to(getRouteOf(index));
  }

  /// Returns the route name associated with the given index from the list of
  /// BottomNavigationBar items.
  ///
  /// Throws a RangeError if the given index is out of range.
  ///
  static String getRouteOf(int index) {
    if (index > navItems.length - 1) {
      throw RangeError(
        "navItems have only ${navItems.length} indexes but the index $index was requested ",
      );
    }

    return navItems[index].routeName;
  }

  static List<BottomNavigationBarItem> getItems() {
    return navItems.map((item) {
      return BottomNavigationBarItem(
        icon: item.icon,
        label: item.title,
        tooltip: item.title,
      );
    }).toList();
  }

  // Returns the list of navigation menu as a drawer list tile which also on clicked takes to that route
  static Widget getDrawerItems() {
    return Obx(() {
      return Column(
        children: List.generate(navItems.length, (index) {
          final item = navItems[index];
          final isSelected = currentIndex.value == index;
          return ListTile(
            leading: item.icon,
            title: Text(
              item.title,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected
                    ? Theme.of(Get.context!).colorScheme.primary
                    : null,
              ),
            ),
            selected: isSelected,
            selectedTileColor: Theme.of(
              Get.context!,
            ).colorScheme.primary.withOpacity(0.1),
            onTap: () {
              onItemClicked(index);
            },
          );
        }),
      );
    });
  }
}

class MyBottomNavBar extends StatefulWidget {
  const MyBottomNavBar({super.key});

  @override
  State<MyBottomNavBar> createState() => _MyBottomNavBarState();
}

class _MyBottomNavBarState extends State<MyBottomNavBar> {
  int currentIndex = BottomNavController.currentIndex.value;

  @override
  void initState() {
    super.initState();
    BottomNavController.currentIndex.listen((value) {
      setState(() {
        currentIndex = value;
      });
    });
  }

  void handleClick(int index) {
    setState(() {
      currentIndex = index;
    });
    BottomNavController.onItemClicked(index);
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      elevation: 2,
      currentIndex: currentIndex,
      onTap: handleClick,
      items: BottomNavController.getItems(),
    );
  }
}
