import 'package:test_project_tentwenty/features/movie/data/datasource/movie_datasource.dart';
import 'package:test_project_tentwenty/features/movie/domain/entities/movie_entity.dart';
import 'package:test_project_tentwenty/features/movie/domain/repositories/upcoming_movie_repostory.dart';

class UpcomingMovieRepositoryImpl implements UpcomingMovieRepostory {
  final MovieRemoteDataSource remoteDataSource;
  UpcomingMovieRepositoryImpl({required this.remoteDataSource});

  @override
  Future<UpcomingMovieEntity> getUpcomingMovies() {
    try{
      final movieModel = remoteDataSource.getUpcomingMovies();
      return movieModel;
    }
    catch(e) {
      rethrow;
    }
  }
}