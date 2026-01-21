import '../entities/liturgical_day.dart';

abstract class LiturgicalRepository {
  Future<LiturgicalDay> getToday();
  Future<LiturgicalDay> getDayByDate(DateTime date);
}