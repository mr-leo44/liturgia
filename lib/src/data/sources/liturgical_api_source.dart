import 'package:dio/dio.dart';
import '../models/liturgical_day_model.dart';

class LiturgicalApiSource {
  final Dio _dio;

  LiturgicalApiSource(this._dio);

  Future<LiturgicalDayModel> getDay(int year, int month, int day) async {
    try {
      // URL de l'API : http://calapi.inadiutorium.cz/api/v0/en/calendars/default/yyyy/mm/dd
      final response = await _dio.get(
        'http://calapi.inadiutorium.cz/api/v0/en/calendars/default/$year/$month/$day',
      );
      return LiturgicalDayModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Erreur lors de la récupération des données : $e');
    }
  }
}