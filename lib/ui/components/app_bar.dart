import 'package:auraschool/routes/app_router.dart';
import 'package:flutter/material.dart';

class ActionsItemModel {
  final IconData icon;
  final String? title;
  final VoidCallback? onTap;
  final String? tooltip;

  const ActionsItemModel({
    required this.icon,
    this.title,
    this.onTap,
    this.tooltip,
  });

  Widget asWidget() {
    return IconButton(icon: Icon(icon), tooltip: tooltip, onPressed: onTap);
  }
}

class MyAppBarController {
  static List<Widget> items = [
    IconButton(icon: const Icon(Icons.search), onPressed: () {}),
    IconButton(
      icon: const Icon(Icons.notifications),
      onPressed: () {
        SlutRouter.to(AppRoutes.HOME);
      },
    ),
    IconButton(icon: const Icon(Icons.person), onPressed: () {}),
  ];
}

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MyAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Aura School'),
      centerTitle: true,
      backgroundColor: Colors.blue,
      elevation: 4,
      actions: MyAppBarController.items,
      leading: IconButton(
        icon: const Icon(Icons.menu),
        onPressed: () => Scaffold.of(context).openDrawer(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
