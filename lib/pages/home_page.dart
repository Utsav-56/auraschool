import 'package:auraschool/ui/components/app_bar.dart';
import 'package:auraschool/ui/components/bottom_navigation_menu.dart';
import 'package:auraschool/ui/components/drawer.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final profileCardLeftItems = [
    Text("Full name"),
    Row(children: [Icon(Icons.timelapse_sharp), Text("DOB: 2061/12/05")]),
    Row(
      children: [Icon(Icons.school_outlined), Text("Class: BCA 3rd semester")],
    ),
    Row(children: [Icon(Icons.person_4_outlined), Text("ROll no: 33")]),
  ];

  final profileCardRightItems = [
    CircleAvatar(
      backgroundImage: AssetImage("assets/images/pp.jpg"),
      radius: 45, // Increased radius for a bigger avatar
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(),
      body: buildProfileCard(),
      bottomNavigationBar: MyBottomNavBar(),
      drawer: MyAppDrawer(),
    );
  }

  Widget buildProfileCard() {
    return SizedBox(
      height: 125,
      child: Card(
        color: Colors.blueAccent,
        elevation: 5,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            spacing: 5,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 3,
                mainAxisAlignment: MainAxisAlignment.start,
                children: profileCardLeftItems,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
                children: profileCardRightItems,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
