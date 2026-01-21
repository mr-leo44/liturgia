import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'src/presentation/providers/router_provider.dart';

void main() {
  runApp(
    // Indispensable pour que Riverpod fonctionne
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // On écoute notre routerProvider
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Calendrier Liturgique',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      // Configuration de GoRouter
      routerConfig: router,
    );
  }
}