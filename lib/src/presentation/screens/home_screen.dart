import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/liturgical_day.dart';
import '../providers/calendar_provider.dart';
import '../providers/router_provider.dart';
import '../utils/liturgical_color_extension.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(calendarNotifierProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('LITURGIA'),
        actions: [
          Consumer(builder: (context, ref, child) {
            final currentLang = ref.watch(languageNotifierProvider);
            return TextButton(
              onPressed: () {
                final newLang = currentLang == 'fr' ? 'en' : 'fr';
                ref.read(languageNotifierProvider.notifier).setLanguage(newLang);
                // Rafraîchir les données de l'API avec la nouvelle langue
                ref.read(calendarNotifierProvider.notifier).refresh();
              },
              child: Text(
                currentLang.toUpperCase(),
                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              ),
            );
          }),
        ],
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).colorScheme.surface,
              Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.4),
            ],
          ),
        ),
        child: state.when(
          initial: () => const Center(child: CircularProgressIndicator.adaptive()),
          loading: () => const Center(child: CircularProgressIndicator.adaptive()),
          error: (msg) => _buildErrorState(msg, ref),
          data: (day) => SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  _buildHeader(day),
                  const SizedBox(height: 32),
                  _buildMainCard(context, day),
                  const SizedBox(height: 32),
                  _buildQuickInfo(day),
                  const Spacer(),
                  _buildDatePicker(context, ref),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(LiturgicalDay day) {
    final formattedDate = DateFormat('EEEE d MMMM', 'fr_FR').format(day.date);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("AUJOURD'HUI",
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.blueGrey.shade400, letterSpacing: 2)),
        Text(formattedDate.toUpperCase(),
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
      ],
    );
  }

  Widget _buildMainCard(BuildContext context, LiturgicalDay day) {
    final color = day.color.toLiturgicalColor();
    final onColor = day.color.toOnLiturgicalColor();

    return Hero(
      tag: 'card_liturgical',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.goNamed(AppRoutes.details,
              pathParameters: {'date': day.date.toIso8601String().split('T')[0]}),
          borderRadius: BorderRadius.circular(32),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(32),
              boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.auto_awesome, color: onColor, size: 30),
                    Icon(Icons.arrow_forward_ios, color: onColor, size: 16),
                  ],
                ),
                const SizedBox(height: 40),
                Text(day.title,
                    style: TextStyle(color: onColor, fontSize: 24, fontWeight: FontWeight.bold, height: 1.2)),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: Colors.black.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                  child: Text(day.rank.toUpperCase(),
                      style: TextStyle(color: onColor, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1)),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickInfo(LiturgicalDay day) {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.wb_sunny_outlined),
          title: const Text("Temps", style: TextStyle(fontSize: 14, color: Colors.grey)),
          trailing: Text(day.season, style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildDatePicker(BuildContext context, WidgetRef ref) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        style: FilledButton.styleFrom(padding: const EdgeInsets.all(20), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
        onPressed: () async {
          final date = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2000), lastDate: DateTime(2100));
          if (date != null) ref.read(calendarNotifierProvider.notifier).loadDate(date);
        },
        icon: const Icon(Icons.calendar_month),
        label: const Text("CHOISIR UNE DATE"),
      ),
    );
  }

  Widget _buildErrorState(String msg, WidgetRef ref) {
    return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Icon(Icons.error_outline, size: 48, color: Colors.red),
      Text("Erreur : $msg"),
      TextButton(onPressed: () => ref.read(calendarNotifierProvider.notifier).loadToday(), child: const Text("Réessayer"))
    ]));
  }
}