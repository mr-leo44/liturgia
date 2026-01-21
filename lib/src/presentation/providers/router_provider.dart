import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

// Importez vos futurs écrans (même s'ils ne sont pas encore créés)
// import '../screens/home_screen.dart';
// import '../screens/details_screen.dart';

part 'router_provider.g.dart';

@riverpod
GoRouter router(RouterRef ref) {
  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true, // Très utile pour le développement
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const Scaffold(body: Center(child: Text('Home'))),
        // Remplacez par HomeScreen() plus tard
        routes: [
          GoRoute(
            path: 'details',
            name: 'details',
            builder: (context, state) => const Scaffold(body: Center(child: Text('Details'))),
            // Remplacez par DetailsScreen() plus tard
          ),
        ],
      ),
    ],
    // Optionnel : Gestion des erreurs de navigation
    errorBuilder: (context, state) => const Scaffold(
      body: Center(child: Text('Page non trouvée')),
    ),
  );
}