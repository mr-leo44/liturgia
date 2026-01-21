import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'calendar_state.dart';
import 'repository_providers.dart';
import 'language_provider.dart';

part 'calendar_provider.g.dart';

@riverpod
class CalendarNotifier extends _$CalendarNotifier {
  @override
  CalendarState build() {
    // On appelle loadToday au démarrage
    Future.microtask(() => loadToday());
    return const CalendarState.initial();
  }

  /// Charge les données pour la date actuelle
  Future<void> loadToday() async {
    await loadDate(DateTime.now());
  }

  /// Charge les données pour une date spécifique
  Future<void> loadDate(DateTime date) async {
    state = const CalendarState.loading();
    try {
      // On récupère la langue actuelle depuis l'autre provider
      final lang = ref.read(languageNotifierProvider);
      
      final day = await ref.read(liturgicalRepositoryProvider).getDayByDate(
        date
      );
      
      state = CalendarState.data(day);
    } catch (e) {
      state = CalendarState.error(e.toString());
    }
  }
  
  /// Rafraîchit la date actuelle (utile lors d'un changement de langue)
  void refresh() {
    state.maybeWhen(
      data: (day) => loadDate(day.date),
      orElse: () => loadToday(),
    );
  }
}