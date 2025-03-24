import 'package:cinepedia_app/features/home/infrastructure/datasources/moviedb_datasource.dart';
import 'package:cinepedia_app/features/home/infrastructure/repositories/movie_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// este repositorio es inmutable
final movieRepositoryProvider = Provider((ref) => MovieRepositoryImpl(MoviedbDatasource()));
