import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:total_x/controllers/auth_provider.dart';
import 'package:total_x/controllers/location_provider.dart';
import 'package:total_x/routes/routes.dart';
import 'package:total_x/views/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocationProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        initialRoute: '/',
        routes: Routes.routes,
        home: const LoginPage(),
      ),
    );
  }
}

