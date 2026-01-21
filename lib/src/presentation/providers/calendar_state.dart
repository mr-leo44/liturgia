import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/liturgical_day.dart';

part 'calendar_state.freezed.dart';

@freezed
class CalendarState with _$CalendarState {
  const factory CalendarState.initial() = _Initial;
  const factory CalendarState.loading() = _Loading;
  const factory CalendarState.data(LiturgicalDay day) = _Data;
  const factory CalendarState.error(String message) = _Error;
}