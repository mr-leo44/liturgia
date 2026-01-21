import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/liturgical_day.dart';
import '../providers/calendar_provider.dart';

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
    // On force le chargement de la date spécifique dès l'ouverture
    Future.microtask(() =>
        ref.read(calendarNotifierProvider.notifier).loadDate(widget.selectedDate));
  }

  Color _getLiturgicalColor(String name) {
    switch (name.toLowerCase()) {
      case 'white': case 'blanc': return Colors.amber.shade400;
      case 'red': case 'rouge': return Colors.redAccent.shade700;
      case 'green': case 'vert': return Colors.green.shade700;
      case 'violet': return Colors.purple.shade700;
      default: return Colors.blueGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(calendarNotifierProvider);

    return Scaffold(
      body: state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err) => Center(child: Text("Erreur : $err")),
        data: (day) => _buildContent(context, day),
      ),
    );
  }

  Widget _buildContent(BuildContext context, LiturgicalDay day) {
    final color = _getLiturgicalColor(day.color);
    final dateLongue = DateFormat('EEEE d MMMM yyyy', 'fr_FR').format(day.date);

    return CustomScrollView(
      slivers: [
        // En-tête dynamique qui se réduit au scroll
        SliverAppBar(
          expandedHeight: 200,
          pinned: true,
          backgroundColor: color,
          foregroundColor: Colors.white,
          flexibleSpace: FlexibleSpaceBar(
            title: Text(day.title,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            background: Stack(
              fit: StackFit.expand,
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [color, color.withOpacity(0.5)],
                    ),
                  ),
                ),
                Positioned(
                  right: -20,
                  bottom: -20,
                  child: Icon(Icons.church, size: 200, color: Colors.white10),
                ),
              ],
            ),
          ),
        ),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle("Calendrier"),
                const SizedBox(height: 8),
                Text(dateLongue.toUpperCase(),
                    style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.w600)),
                const Divider(height: 40),

                _buildSectionTitle("Identité Liturgique"),
                const SizedBox(height: 16),
                _buildInfoCard(
                  icon: Icons.layers_outlined,
                  label: "Temps Liturgique",
                  value: day.season,
                  accentColor: color,
                ),
                _buildInfoCard(
                  icon: Icons.workspace_premium_outlined,
                  label: "Rang de la Célébration",
                  value: day.rank,
                  accentColor: color,
                ),
                _buildInfoCard(
                  icon: Icons.palette_outlined,
                  label: "Couleur des Vêtements",
                  value: day.color,
                  accentColor: color,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: 1.5),
    );
  }

  Widget _buildInfoCard({required IconData icon, required String label, required String value, required Color accentColor}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, color: accentColor),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
              Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}