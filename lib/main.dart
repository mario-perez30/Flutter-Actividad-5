import 'package:flutter/material.dart';
import 'routing/app_routes.dart';
import 'routing/routes.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Actividad 5 Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      routes: appRoutes, 
      initialRoute: Routes.splash, 
    );
  }
}