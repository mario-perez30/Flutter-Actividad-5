import 'package:flutter/material.dart';
import '../routing/routes.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5)).then((value) {
      Navigator.pushReplacementNamed(context, Routes.login);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const FlutterLogo(size: 100), 
            const SizedBox(height: 20),
            const Text("Personajes Legendarios", 
              style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic)),
            const SizedBox(height: 50),
            const SizedBox(
              width: 50,
              height: 50,
              child: CircularProgressIndicator(), 
            ),
            const SizedBox(height: 10),
            const Text("Cargando..."),
          ],
        ),
      ),
    );
  }
}