import '../../domain/entities/liturgical_day.dart';
import '../../domain/repositories/liturgical_repository.dart';
import '../models/liturgical_day_model.dart';
import '../sources/liturgical_api_source.dart';

class LiturgicalRepositoryImpl implements LiturgicalRepository {
  final LiturgicalApiSource _dataSource;

  LiturgicalRepositoryImpl(this._dataSource);

  @override
  Future<LiturgicalDay> getToday() {
    final now = DateTime.now();
    return getDayByDate(now);
  }

  @override
  Future<LiturgicalDay> getDayByDate(DateTime date, {String locale = 'fr'}) async {
    final model = await _dataSource.getDay(
      date.year,
      date.month,
      date.day,
      locale: locale,
    );
    return model.toEntity();
  }
}