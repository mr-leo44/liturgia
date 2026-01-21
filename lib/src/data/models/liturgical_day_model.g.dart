// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'liturgical_day_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LiturgicalDayModelImpl _$$LiturgicalDayModelImplFromJson(
        Map<String, dynamic> json) =>
    _$LiturgicalDayModelImpl(
      date: json['date'] as String,
      season: json['season'] as String,
      celebrations: (json['celebrations'] as List<dynamic>)
          .map((e) => CelebrationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$LiturgicalDayModelImplToJson(
        _$LiturgicalDayModelImpl instance) =>
    <String, dynamic>{
      'date': instance.date,
      'season': instance.season,
      'celebrations': instance.celebrations,
    };

_$CelebrationModelImpl _$$CelebrationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CelebrationModelImpl(
      title: json['title'] as String,
      colour: json['colour'] as String,
      rank: json['rank'] as String,
    );

Map<String, dynamic> _$$CelebrationModelImplToJson(
        _$CelebrationModelImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'colour': instance.colour,
      'rank': instance.rank,
    };
