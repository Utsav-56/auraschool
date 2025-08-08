// ignore_for_file: avoid_print

import 'package:get/get.dart';
import '../app_utils/notifier.dart';
import 'package:flutter/widgets.dart' show Widget;

export 'package:auraschool/app_configs/app_routes.dart';

class AppPages {
  // Map to store the routes and their corresponding widgets
  static Map<String, Widget> routes = {};

  static void registerRoutes(Map<String, Widget> routesMap) {
    routes = routesMap;
  }

  static void generatePages() {
    routes.forEach((name, pageWidget) {
      pages.add(GetPage(name: name, page: () => pageWidget));
    });
  }

  static Widget get(String routeName) => routes[routeName]!;

  static List<GetPage> pages = [];
}

class SlutRouter {
  static bool _registered = false;
  static List<GetPage> get pages => AppPages.pages;

  static Function()? onRouteChangedCallback;

  static void init() {
    if (!_registered) {
      throw Exception(
        "Routes are not registered Please register them first to init",
      );
    }

    AppPages.generatePages();
  }

  static void setOnRouteChangedCallback(Function() callback) {
    onRouteChangedCallback = callback;
  }

  static void registerRoutes(Map<String, Widget> routesMap) {
    AppPages.registerRoutes(routesMap);
    _registered = true;
  }

  static Future<T?> to<T>(String routeName, {dynamic arguments}) async {
    // Check if the route is already the current route
    if (Get.currentRoute == routeName) {
      print("Already on route $routeName");
      return null;
    }

    // Check if the route name exists in our routes
    final exists = AppPages.pages.any((route) => route.name == routeName);
    if (!exists) {
      Notifier.showToast(
        'Route $routeName does not exist in AppPages.routes',
        type: ToastType.error,
      );
      return Get.toNamed<T>("/");
    }

    try {
      var result = Get.toNamed<T>(routeName, arguments: arguments);
      onRouteChangedCallback?.call();
      return result;
    } on Exception catch (e) {
      print(e);
      return null;
    }
  }

  static void off(String routeName, {dynamic arguments}) {
    Get.offNamed(routeName, arguments: arguments);
  }

  static void offAll(String routeName, {dynamic arguments}) {
    Get.offAllNamed(routeName, arguments: arguments);
  }

  static void back<T>({T? result}) {
    Get.back(result: result);
  }

  static Future<T?> push<T>(String routeName, {dynamic arguments}) async {
    return Get.toNamed<T>(routeName, arguments: arguments);
  }

  static void pop<T>({T? result}) {
    Get.back(result: result);
  }

  static void replace(String routeName, {dynamic arguments}) {
    Get.offNamed(routeName, arguments: arguments);
  }

  static void clearAndGo(String routeName, {dynamic arguments}) {
    Get.offAllNamed(routeName, arguments: arguments);
  }

  static void dialog(Widget dialog) {
    Get.dialog(dialog);
  }

  static void bottomSheet(Widget sheet) {
    Get.bottomSheet(sheet);
  }
}
