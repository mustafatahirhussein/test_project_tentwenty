import 'package:test_project_tentwenty/features/movie/domain/entities/movie_entity.dart';

abstract class UpcomingMovieRepostory {

  Future<UpcomingMovieEntity> getUpcomingMovies();
}