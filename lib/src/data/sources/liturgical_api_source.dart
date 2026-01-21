import 'package:dio/dio.dart';
import '../models/liturgical_day_model.dart';

class LiturgicalApiSource {
  final Dio _dio;

  LiturgicalApiSource(this._dio);

  Future<LiturgicalDayModel> getDay(int year, int month, int day, {String locale = 'fr'}) async {
    try {
      // L'URL contient maintenant dynamiquement la locale
      final response = await _dio.get(
        'http://calapi.inadiutorium.cz/api/v0/$locale/calendars/default/$year/$month/$day',
      );
      return LiturgicalDayModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Erreur API : $e');
    }
  }
}