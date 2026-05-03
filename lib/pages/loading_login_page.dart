import 'package:flutter/material.dart';
import '../routing/routes.dart';

class LoadingLoginPage extends StatefulWidget {
  final String username;
  const LoadingLoginPage({super.key, required this.username});

  @override
  State<LoadingLoginPage> createState() => _LoadingLoginPageState();
}

class _LoadingLoginPageState extends State<LoadingLoginPage> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2)).then((_) {
      if (mounted) {

        Navigator.pushReplacementNamed(
          context, 
          Routes.home, 
          arguments: widget.username
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade900, 
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(color: Colors.white),
            const SizedBox(height: 20),
            Text(
              "Iniciando sesión como ${widget.username}...",
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}