import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'calendar_state.dart';
import 'repository_providers.dart';

part 'calendar_provider.g.dart';

@riverpod
class CalendarNotifier extends _$CalendarNotifier {
  @override
  CalendarState build() {
    loadToday();
    return const CalendarState.initial();
  }

  Future<void> loadDate(DateTime date) async {
    state = const CalendarState.loading();
    try {
      // On récupère la langue actuelle
      final lang = ref.read(languageNotifierProvider);
      final day = await ref.read(liturgicalRepositoryProvider).getDayByDate(date, locale: lang);
      state = CalendarState.data(day);
    } catch (e) {
      state = CalendarState.error(e.toString());
    }
  }

  // Ajoutez cette méthode pour rafraîchir quand on change de langue
  void refresh() {
    // On recharge la date actuelle avec la nouvelle langue
    state.maybeWhen(
      data: (day) => loadDate(day.date),
      orElse: () => loadToday(),
    );
  }
}