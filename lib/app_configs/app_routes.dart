import 'package:auraschool/pages/home_page.dart';
import 'package:auraschool/pages/notice_page.dart' show NoticePage;
import 'package:auraschool/pages/calendar_page.dart';
import 'package:auraschool/pages/academic_details_page.dart';
import 'package:auraschool/pages/library_page.dart';
import 'package:auraschool/pages/profile_page.dart';
import 'package:auraschool/pages/transactions_page.dart';
import 'package:auraschool/pages/login_page.dart';
import 'package:auraschool/pages/signup_page.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static const String HOME = "/home";
  static const String NOTICE = "/notice";
  static const String CALENDAR = "/calendar";
  static const String ACADEMIC_DETAILS = "/academic-details";
  static const String LIBRARY = "/library";
  static const String PROFILE = "/profile";
  static const String TRANSACTIONS = "/transactions";
  static const String LOGIN = "/login";
  static const String SIGNUP = "/signup";

  static Map<String, Widget> routesMap = {
    HOME: HomePage(),
    NOTICE: NoticePage(),
    CALENDAR: CalendarPage(),
    ACADEMIC_DETAILS: AcademicDetailsPage(),
    LIBRARY: LibraryPage(),
    PROFILE: ProfilePage(),
    TRANSACTIONS: TransactionsPage(),
    LOGIN: LoginPage(),
    SIGNUP: SignupPage(),
  };
}
