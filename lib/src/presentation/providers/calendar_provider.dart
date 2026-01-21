import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'calendar_state.dart';
import 'repository_providers.dart';

part 'calendar_provider.g.dart';

@riverpod
class CalendarNotifier extends _$CalendarNotifier {
  @override
  CalendarState build() {
    // Au démarrage, on charge les données d'aujourd'hui
    loadToday();
    return const CalendarState.initial();
  }

  Future<void> loadToday() async {
    state = const CalendarState.loading();
    try {
      final repository = ref.read(liturgicalRepositoryProvider);
      final day = await repository.getToday();
      state = CalendarState.data(day);
    } catch (e) {
      state = CalendarState.error(e.toString());
    }
  }

  Future<void> loadDate(DateTime date) async {
    state = const CalendarState.loading();
    try {
      final repository = ref.read(liturgicalRepositoryProvider);
      final day = await repository.getDayByDate(date);
      state = CalendarState.data(day);
    } catch (e) {
      state = CalendarState.error(e.toString());
    }
  }
}