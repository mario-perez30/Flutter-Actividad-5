import 'package:flutter/material.dart';
import '../pages/login_page.dart';
import '../pages/welcome_page.dart';
import '../pages/splash_page.dart';
import '../pages/character_detail_page.dart';
import '../pages/loading_login_page.dart';
import 'routes.dart';

Map<String, Widget Function(BuildContext)> get appRoutes {
  return {
    Routes.splash: (context) => const SplashPage(),
    Routes.loadingLogin: (context) {
      final username = ModalRoute.of(context)!.settings.arguments as String;
      return LoadingLoginPage(username: username);
      },
    Routes.login: (context) => const LoginPage(),
    Routes.home: (context) {
      final username = ModalRoute.of(context)!.settings.arguments as String;
      return WelcomePage(username: username);
    },
    Routes.detail: (context) {
      final characterId = ModalRoute.of(context)!.settings.arguments as int;
      return CharacterDetailPage(characterId: characterId);
    },
  };
}