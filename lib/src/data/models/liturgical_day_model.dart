import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/liturgical_day.dart';

part 'liturgical_day_model.freezed.dart';
part 'liturgical_day_model.g.dart';

@freezed
class LiturgicalDayModel with _$LiturgicalDayModel {
  const factory LiturgicalDayModel({
    required String date,
    required String season,
    required List<CelebrationModel> celebrations,
  }) = _LiturgicalDayModel;

  factory LiturgicalDayModel.fromJson(Map<String, dynamic> json) =>
      _$LiturgicalDayModelFromJson(json);
}

@freezed
class CelebrationModel with _$CelebrationModel {
  const factory CelebrationModel({
    required String title,
    required String colour,
    required String rank,
  }) = _CelebrationModel;

  factory CelebrationModel.fromJson(Map<String, dynamic> json) =>
      _$CelebrationModelFromJson(json);
}

// Extension pour transformer facilement le modèle de l'API en notre entité métier
extension LiturgicalDayMapper on LiturgicalDayModel {
  LiturgicalDay toEntity() {
    return LiturgicalDay(
      date: DateTime.parse(date),
      season: season,
      title: celebrations.isNotEmpty ? celebrations.first.title : 'Férie',
      color: celebrations.isNotEmpty ? celebrations.first.colour : 'green',
      rank: celebrations.isNotEmpty ? celebrations.first.rank : '',
    );
  }
}