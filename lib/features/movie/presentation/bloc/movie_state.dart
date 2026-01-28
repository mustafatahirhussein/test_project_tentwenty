import 'package:test_project_tentwenty/features/movie/domain/entities/movie_entity.dart';

abstract class MovieState {}

class MovieInitialState extends MovieState {}

class MovieLoadingState extends MovieState {}

class MovieSuccessState extends MovieState {
  final UpcomingMovieEntity model;
  MovieSuccessState(this.model);
}

class MovieFailuretate extends MovieState {
  final String error;
  MovieFailuretate(this.error);
}