import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/liturgical_day.dart';
import '../providers/calendar_provider.dart';
import '../providers/calendar_state.dart';
import '../providers/language_provider.dart';
import '../providers/router_provider.dart';
import '../utils/liturgical_color_extension.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late PageController _pageController;
  final int _initialPage = 10000;
  late DateTime _referenceDate;

  @override
  void initState() {
    super.initState();
    _referenceDate = DateTime.now();
    _pageController = PageController(initialPage: _initialPage);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(calendarNotifierProvider);
    final currentLang = ref.watch(languageNotifierProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: false, // Empêche l'overflow dû au clavier
      appBar: AppBar(
        title: const Text(
          'LITURGIA',
          style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          // Bouton de changement de langue
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: TextButton(
              onPressed: () {
                final newLang = currentLang == 'fr' ? 'en' : 'fr';
                ref
                    .read(languageNotifierProvider.notifier)
                    .setLanguage(newLang);
                ref.read(calendarNotifierProvider.notifier).refresh();
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black26),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  currentLang.toUpperCase(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: PageView.builder(
        controller: _pageController,
        onPageChanged: (index) {
          final offset = index - _initialPage;
          final newDate = _referenceDate.add(Duration(days: offset));
          ref.read(calendarNotifierProvider.notifier).loadDate(newDate);
        },
        itemBuilder: (context, index) {
          return _buildPageContent(state);
        },
      ),
    );
  }

  Widget _buildPageContent(CalendarState state) {
    return Container(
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
        initial: () =>
            const Center(child: CircularProgressIndicator.adaptive()),
        loading: () =>
            const Center(child: CircularProgressIndicator.adaptive()),
        error: (msg) => _buildNoConnectionState(msg, ref),
        data: (day) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                _buildHeader(day),
                const SizedBox(height: 32),
                _buildMainCard(day),
                const SizedBox(height: 32),
                _buildQuickInfo(day),
                const Spacer(),
                _buildSwipeHint(),
                const SizedBox(height: 16),
                _buildDatePicker(ref),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(LiturgicalDay day) {
    final lang = ref.watch(languageNotifierProvider);

    final now = DateTime.now();
    final isToday =
        day.date.year == now.year &&
        day.date.month == now.month &&
        day.date.day == now.day;
    final formattedDate = DateFormat(
      'EEEE d MMMM',
      lang == 'fr' ? 'fr_FR' : 'en_US',
    ).format(day.date);

    String label;
    if (isToday) {
      label = lang == 'fr' ? "AUJOURD'HUI" : "TODAY";
    } else {
      // Si ce n'est pas aujourd'hui, on affiche juste "CALENDRIER" ou la date courte
      label = lang == 'fr' ? "CALENDRIER" : "CALENDAR";
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.blueGrey.shade400,
            letterSpacing: 2,
          ),
        ),
        Text(
          formattedDate.toUpperCase(),
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
        ),
      ],
    );
  }

  Widget _buildMainCard(LiturgicalDay day) {
    final color = day.color.toLiturgicalColor();
    final onColor = day.color.toOnLiturgicalColor();

    return Hero(
      tag: 'card_liturgical',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.goNamed(
            AppRoutes.details,
            pathParameters: {'date': day.date.toIso8601String().split('T')[0]},
          ),
          borderRadius: BorderRadius.circular(32),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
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
                Text(
                  day.title,
                  style: TextStyle(
                    color: onColor,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    day.rank.toUpperCase(),
                    style: TextStyle(
                      color: onColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickInfo(LiturgicalDay day) {
    final lang = ref.watch(languageNotifierProvider);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Icon(Icons.wb_sunny_outlined, color: Colors.blueGrey),
      ),
      title: Text(
        lang == 'fr' ? "Temps" : "Season",
        style: const TextStyle(fontSize: 14, color: Colors.grey),
      ),
      trailing: Text(
        day.season,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }

  Widget _buildSwipeHint() {
    return const Center(
      child: Column(
        children: [
          Icon(Icons.unfold_more_rounded, color: Colors.grey, size: 20),
          Text(
            "Swipe pour changer de jour",
            style: TextStyle(color: Colors.grey, fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _buildDatePicker(WidgetRef ref) {
    final lang = ref.watch(languageNotifierProvider);
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
        ),
        onPressed: () async {
          final date = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2100),
          );
          if (date != null) {
            ref.read(calendarNotifierProvider.notifier).loadDate(date);
            final difference = date.difference(_referenceDate).inDays;
            _pageController.jumpToPage(_initialPage + difference);
          }
        },
        icon: const Icon(Icons.calendar_month),
        label: Text(lang == 'fr' ? "CHOISIR UNE DATE" : "SELECT A DATE"),
      ),
    );
  }

  Widget _buildNoConnectionState(String msg, WidgetRef ref) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),  
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Une icône douce et explicite
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.wifi_off_rounded,
                size: 64,
                color: Colors.orange.shade400,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "Oups ! Pas de connexion",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              "L'application a besoin d'Internet pour récupérer le calendrier liturgique. Vérifiez votre Wi-Fi ou vos données mobiles.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600, height: 1.5),
            ),
            const SizedBox(height: 32),
            // Bouton d'action pro
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () =>
                    ref.read(calendarNotifierProvider.notifier).loadToday(),
                icon: const Icon(Icons.refresh_rounded),
                label: const Text("Réessayer"),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  backgroundColor: Colors.blueGrey.shade800,
                ),
              ),
            ),
          ],
        ),
      )
    );
  }

  // Widget _buildErrorState(String msg) {
  //   return Center(
  //     child: Column(
  //       mainAxisAlignment: MainAxisAlignment.center,
  //       children: [
  //         const Icon(Icons.error_outline, size: 48, color: Colors.red),
  //         const SizedBox(height: 16),
  //         Text("Erreur : $msg"),
  //         TextButton(
  //           onPressed: () =>
  //               ref.read(calendarNotifierProvider.notifier).loadToday(),
  //           child: const Text("Réessayer"),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
