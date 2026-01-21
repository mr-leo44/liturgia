import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'language_provider.g.dart';

@riverpod
class LanguageNotifier extends _$LanguageNotifier {
  @override
  String build() => 'fr'; // Langue par défaut

  void setLanguage(String code) {
    state = code;
  }
}