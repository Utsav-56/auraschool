import 'package:flutter/material.dart' show IconData, VoidCallback;
import 'package:font_awesome_flutter/font_awesome_flutter.dart'
    show FontAwesomeIcons;
import 'package:get/get.dart';
import 'package:auraschool/app_configs/app_routes.dart';

class MenuItems {
  final IconData icon;
  final String label;
  final VoidCallback onClick;

  MenuItems({required this.icon, required this.label, required this.onClick});

  static List<MenuItems> items = [
    MenuItems(
      icon: FontAwesomeIcons.moneyBill,
      label: "Transactions",
      onClick: () => Get.toNamed(AppRoutes.TRANSACTIONS),
    ),
    MenuItems(
      icon: FontAwesomeIcons.bus,
      label: "Transportation",
      onClick: () => print("Transportation clicked"),
    ),
    MenuItems(
      icon: FontAwesomeIcons.graduationCap,
      label: "Academic Details",
      onClick: () => Get.toNamed(AppRoutes.ACADEMIC_DETAILS),
    ),
    MenuItems(
      icon: FontAwesomeIcons.stickyNote,
      label: "Notes",
      onClick: () => print("Notes clicked"),
    ),
    MenuItems(
      icon: FontAwesomeIcons.calendar,
      label: "Calendar",
      onClick: () => Get.toNamed(AppRoutes.CALENDAR),
    ),
    MenuItems(
      icon: FontAwesomeIcons.fileLines,
      label: "Documents",
      onClick: () => print("Documents clicked"),
    ),
    MenuItems(
      icon: FontAwesomeIcons.book,
      label: "Library",
      onClick: () => Get.toNamed(AppRoutes.LIBRARY),
    ),
    MenuItems(
      icon: FontAwesomeIcons.video,
      label: "Meeting",
      onClick: () => print("Meeting clicked"),
    ),
    MenuItems(
      icon: FontAwesomeIcons.comments,
      label: "Conversation",
      onClick: () => print("Conversation clicked"),
    ),
    MenuItems(
      icon: FontAwesomeIcons.chartLine,
      label: "Evaluation Report",
      onClick: () => print("Evaluation Report clicked"),
    ),
    MenuItems(
      icon: FontAwesomeIcons.bookOpen,
      label: "Lesson Plan",
      onClick: () => print("Lesson Plan clicked"),
    ),
    MenuItems(
      icon: FontAwesomeIcons.laptop,
      label: "Learning Materials",
      onClick: () => print("Learning Materials clicked"),
    ),
    MenuItems(
      icon: FontAwesomeIcons.clockRotateLeft,
      label: "Timetable",
      onClick: () => print("Timetable clicked"),
    ),
    MenuItems(
      icon: FontAwesomeIcons.locationDot,
      label: "GPS Tracker",
      onClick: () => print("GPS Tracker clicked"),
    ),
    MenuItems(
      icon: FontAwesomeIcons.listCheck,
      label: "Homework",
      onClick: () => print("Homework clicked"),
    ),
    MenuItems(
      icon: FontAwesomeIcons.userGraduate,
      label: "My Profile",
      onClick: () => Get.toNamed(AppRoutes.PROFILE),
    ),
  ];
}
