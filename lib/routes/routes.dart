
import 'package:flutter/material.dart';
import 'package:total_x/views/add_user.dart';
import 'package:total_x/views/home.dart';


class Routes {
  static final Map<String, WidgetBuilder> routes = {
    '/home': (context) => HomeScreen(),
    '/add_user': (context) => AddUserScreen(),
  };
}
