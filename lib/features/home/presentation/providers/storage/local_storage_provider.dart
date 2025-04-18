import 'package:cinepedia_app/features/home/domain/repositories/local_storage_repository.dart';
import 'package:cinepedia_app/features/home/infrastructure/datasources/isar_datasource.dart';
import 'package:cinepedia_app/features/home/infrastructure/repositories/local_storage_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final localStorageRepositoryProvider = Provider<LocalStorageRepository>((ref) {
  return LocalStorageRepositoryImpl(localStorageDatasource: IsarDatasource());
});
