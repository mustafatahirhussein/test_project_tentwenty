import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:test_project_tentwenty/features/movie/data/datasource/movie_datasource.dart';
import 'package:test_project_tentwenty/features/movie/data/repositories/upcoming_movie_repository_impl.dart';
import 'package:test_project_tentwenty/features/movie/domain/repositories/upcoming_movie_repostory.dart';

final sl = GetIt.instance;

Future<void> initLocator() async {
  sl.registerLazySingleton<UpcomingMovieRepostory>(
    () => UpcomingMovieRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<MovieRemoteDataSource>(
    () => MovieDatasourceImpl(dio: sl()),
  );

    sl.registerLazySingleton(() => Dio());
}
