import 'package:test_project_tentwenty/features/movie/data/models/video_player_mode.dart';
import 'package:test_project_tentwenty/features/movie/domain/entities/movie_entity.dart';

abstract class UpcomingMovieRepostory {

  Future<UpcomingMovieEntity> getUpcomingMovies();
  Future<VideoPlayerModel> getMovieTrailer(String movieId);
}