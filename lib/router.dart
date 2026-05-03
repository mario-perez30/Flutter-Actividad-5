import 'package:go_router/go_router.dart';
import 'pages/login_page.dart';
import 'pages/welcome_page.dart';
import 'pages/character_detail_page.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/welcome',
      builder: (context, state) {
        final username = state.extra as String?;
        return WelcomePage(username: username ?? 'Usuario');
      },
    ),
    GoRoute(
      path: '/character/:id',
      builder: (context, state) {
        final characterId = int.parse(state.pathParameters['id'] ?? '0');
        return CharacterDetailPage(characterId: characterId);
      },
    ),
  ],
);
