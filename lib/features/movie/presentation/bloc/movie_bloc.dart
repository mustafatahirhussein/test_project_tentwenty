import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_project_tentwenty/features/movie/data/models/upcoming_movie_model.dart';
import 'package:test_project_tentwenty/features/movie/domain/repositories/upcoming_movie_repostory.dart';
import 'package:test_project_tentwenty/features/movie/presentation/bloc/movie_event.dart';
import 'package:test_project_tentwenty/features/movie/presentation/bloc/movie_state.dart';

class MovieBloc extends Bloc<MovieEvent, MovieState> {
  final UpcomingMovieRepostory _repostory;
  MovieBloc(this._repostory) : super(MovieInitialState());

  fetchUpcomingMovies() async {
    emit(MovieLoadingState());

    try {
      final movie = await _repostory.getUpcomingMovies();
      final item = UpcomingMovieModel.fromEntity(movie);

      emit(MovieSuccessState(item));
    } catch (e) {
      emit(MovieFailuretate(e.toString()));
    }
  }

  getMovieTrailer(String movieId) async {
    emit(MovieLoadingState());

    try {
      final trailer = await _repostory.getMovieTrailer(movieId);

      emit(TrailerSuccess(trailer));
    } catch (e) {
      emit(TrailerFailuretate(e.toString()));
    }
  }
}
