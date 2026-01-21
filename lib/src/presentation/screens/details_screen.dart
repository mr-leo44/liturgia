import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/liturgical_day.dart';
import '../providers/calendar_provider.dart';
import '../utils/liturgical_color_extension.dart';

class DetailsScreen extends ConsumerStatefulWidget {
  final DateTime selectedDate;
  const DetailsScreen({super.key, required this.selectedDate});

  @override
  ConsumerState<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends ConsumerState<DetailsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        ref.read(calendarNotifierProvider.notifier).loadDate(widget.selectedDate));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(calendarNotifierProvider);

    return Scaffold(
      body: state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err) => Center(child: Text("Erreur : $err")),
        data: (day) => _buildSliverContent(day),
      ),
    );
  }

  Widget _buildSliverContent(LiturgicalDay day) {
    final color = day.color.toLiturgicalColor();
    final onColor = day.color.toOnLiturgicalColor();
    final dateLongue = DateFormat('EEEE d MMMM yyyy', 'fr_FR').format(day.date);

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 250,
          pinned: true,
          backgroundColor: color,
          elevation: 0,
          flexibleSpace: FlexibleSpaceBar(
            background: Hero(
              tag: 'card_liturgical',
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [color, color.withOpacity(0.8)],
                  ),
                ),
                child: Center(
                  child: Icon(Icons.church, size: 100, color: onColor.withOpacity(0.2)),
                ),
              ),
            ),
            title: Text(day.title,
                style: TextStyle(color: onColor, fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(dateLongue.toUpperCase(),
                    style: const TextStyle(letterSpacing: 1.2, fontWeight: FontWeight.bold, color: Colors.grey)),
                const SizedBox(height: 32),
                _buildInfoTile("SAISON", day.season, Icons.wb_twilight, color),
                _buildInfoTile("COULEUR", day.color, Icons.palette_outlined, color),
                _buildInfoTile("RANG", day.rank, Icons.grade_outlined, color),
                const SizedBox(height: 40),
                const Text("À PROPOS", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 2)),
                const SizedBox(height: 16),
                Text("Cette célébration appartient au temps ${day.season.toLowerCase()}. Elle est célébrée avec la couleur ${day.color.toLowerCase()} en tant que ${day.rank.toLowerCase()}.",
                    style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.black87)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoTile(String label, String value, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
              Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}