import 'package:auraschool/app_configs/consts.dart';
import 'package:auraschool/app_models/menu_models.dart';
import 'package:auraschool/ui/components/app_bar.dart';
import 'package:auraschool/ui/components/bottom_navigation_menu.dart';
import 'package:auraschool/ui/components/drawer.dart';
import 'package:auraschool/ui/components/home_page/menu_links_grid.dart';
import 'package:auraschool/ui/components/home_page/profile_card.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(),
      body: Column(children: [ProfileCard(), MenuLinksGrid()]),
      bottomNavigationBar: MyBottomNavBar(),
      drawer: MyAppDrawer(),
    );
  }
}
