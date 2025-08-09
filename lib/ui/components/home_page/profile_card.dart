import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  ProfileCard({super.key});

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
