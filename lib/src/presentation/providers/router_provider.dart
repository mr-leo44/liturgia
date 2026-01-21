import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

// Import des écrans
import '../screens/home_screen.dart';
import '../screens/details_screen.dart';

part 'router_provider.g.dart';

/// Constantes pour les noms de routes (Évite les erreurs de string partout dans l'app)
class AppRoutes {
  static const String home = 'home';
  static const String details = 'details';
}

@riverpod
GoRouter router(RouterRef ref) {
  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    routes: [
      // ROUTE PRINCIPALE (Recherche et calendrier)
      GoRoute(
        path: '/',
        name: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
        routes: [
          // ROUTE DETAILS (avec passage de date en paramètre)
          // Le ":" indique que "date" est un paramètre variable
          GoRoute(
            path: 'details/:date',
            name: AppRoutes.details,
            builder: (context, state) {
              // On récupère la date depuis l'URL (ex: /details/2026-01-21)
              final dateString = state.pathParameters['date'] ?? '';
              final date = DateTime.tryParse(dateString) ?? DateTime.now();

              return DetailsScreen(selectedDate: date);
            },
          ),
        ],
      ),
    ],
    // Écran d'erreur personnalisé
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('Page non trouvée : ${state.error}')),
    ),
  );
}