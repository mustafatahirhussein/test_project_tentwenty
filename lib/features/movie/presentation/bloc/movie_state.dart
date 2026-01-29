import 'package:test_project_tentwenty/features/movie/data/models/video_player_mode.dart';
import 'package:test_project_tentwenty/features/movie/domain/entities/movie_entity.dart';

abstract class MovieState {}

class MovieInitialState extends MovieState {}

class MovieLoadingState extends MovieState {}

class MovieSuccessState extends MovieState {
  final UpcomingMovieEntity model;
  MovieSuccessState(this.model);
}

class TrailerSuccess extends MovieState {
  final VideoPlayerModel model;
  TrailerSuccess(this.model);
}

class TrailerFailuretate extends MovieState {
  final String error;
  TrailerFailuretate(this.error);
}

class MovieFailuretate extends MovieState {
  final String error;
  MovieFailuretate(this.error);
}