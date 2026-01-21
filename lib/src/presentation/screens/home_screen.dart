import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart'; // Pour un format de date élégant

import '../../domain/entities/liturgical_day.dart';
import '../providers/calendar_provider.dart';
import '../providers/router_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Color _getLiturgicalColor(String name) {
    switch (name.toLowerCase()) {
      case 'white':
      case 'bianco':
        return Colors.amber.shade300;
      case 'red':
        return Colors.redAccent.shade700;
      case 'green':
        return Colors.green.shade700;
      case 'violet':
        return Colors.deepPurple.shade700;
      default:
        return Colors.blueGrey;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(calendarNotifierProvider);

    return Scaffold(
      // Permet au gradient de passer sous la barre de statut
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Liturgia',
            style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.1)),
        centerTitle: true,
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
              Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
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
                  _buildInfoTile(Icons.auto_stories_outlined, "Temps", day.season),
                  _buildInfoTile(Icons.color_lens_outlined, "Couleur", day.color),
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
    // Utilise intl pour un format "Lundi 21 Janvier"
    final formattedDate = DateFormat('EEEE d MMMM', 'fr_FR').format(day.date);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "AUJOURD'HUI",
          style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.blueGrey.shade400,
              letterSpacing: 2
          ),
        ),
        Text(
          formattedDate.toUpperCase(),
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
        ),
      ],
    );
  }

  Widget _buildMainCard(BuildContext context, LiturgicalDay day) {
    final color = _getLiturgicalColor(day.color);

    return Hero(
      tag: 'card_${day.date.toIso8601String()}',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            final dateStr = day.date.toIso8601String().split('T')[0];
            context.goNamed(
              AppRoutes.details,
              pathParameters: {'date': dateStr},
            );
          },
          borderRadius: BorderRadius.circular(32),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.4),
                  blurRadius: 25,
                  offset: const Offset(0, 12),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.auto_awesome, color: Colors.white, size: 30),
                    Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
                  ],
                ),
                const SizedBox(height: 40),
                Text(
                  day.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    day.rank.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: Colors.blueGrey),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
              Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildDatePicker(BuildContext context, WidgetRef ref) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
          ]
      ),
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.all(20),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        ),
        icon: const Icon(Icons.calendar_month),
        onPressed: () async {
          final picked = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2100),
          );
          if (picked != null) {
            ref.read(calendarNotifierProvider.notifier).loadDate(picked);
          }
        },
        label: const Text("CONSULTER UNE AUTRE DATE", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
      ),
    );
  }

  Widget _buildErrorState(String msg, WidgetRef ref) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 16),
          Text("Oups ! $msg"),
          TextButton(
            onPressed: () => ref.read(calendarNotifierProvider.notifier).loadToday(),
            child: const Text("Réessayer"),
          )
        ],
      ),
    );
  }
}