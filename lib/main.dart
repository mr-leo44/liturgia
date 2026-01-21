import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'src/presentation/providers/router_provider.dart';
import 'src/presentation/providers/language_provider.dart';

import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialisation des locales pour Flutter (Dates, Mois)
  await initializeDateFormatting('fr_FR', null);
  await initializeDateFormatting('en_US', null);

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final lang = ref.watch(languageNotifierProvider);

    return MaterialApp.router(
      title: 'Liturgia',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blueGrey,
        brightness: Brightness.light,
      ),
      // Définit la langue de l'interface Flutter selon le choix de l'utilisateur
      locale: Locale(lang),
      routerConfig: router,
    );
  }
}