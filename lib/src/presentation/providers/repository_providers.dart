import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/liturgical_repository_impl.dart';
import '../../data/sources/liturgical_api_source.dart';
import '../../domain/repositories/liturgical_repository.dart';

part 'repository_providers.g.dart';

// 1. Fournir l'instance Dio
@riverpod
Dio dio(DioRef ref) => Dio();

// 2. Fournir la source de données
@riverpod
LiturgicalApiSource liturgicalApiSource(LiturgicalApiSourceRef ref) {
  final dio = ref.watch(dioProvider);
  return LiturgicalApiSource(dio);
}

// 3. Fournir le Repository (on retourne l'interface, pas l'implémentation)
@riverpod
LiturgicalRepository liturgicalRepository(LiturgicalRepositoryRef ref) {
  final dataSource = ref.watch(liturgicalApiSourceProvider);
  return LiturgicalRepositoryImpl(dataSource);
}