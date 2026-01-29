import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:test_project_tentwenty/core/constants/constants.dart';
import 'package:test_project_tentwenty/features/movie/data/models/video_player_mode.dart';
import 'package:test_project_tentwenty/features/movie/domain/entities/movie_entity.dart';

abstract class MovieRemoteDataSource {
  Future<UpcomingMovieEntity> getUpcomingMovies();
  Future<VideoPlayerModel> getMovieTrailer(String movieId);
}

class MovieDatasourceImpl implements MovieRemoteDataSource {
  final Dio dio;
  MovieDatasourceImpl({required this.dio});

  @override
  Future<UpcomingMovieEntity> getUpcomingMovies() async {
    try {
      final response = await dio.get(
        Constants.movies,
        options: Options(
          headers: {"Authorization": "Bearer ${Constants.token}"},
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        return UpcomingMovieEntity.fromJson(response.data);
      } else {
        throw Exception(response.statusMessage);
      }
    } on DioException catch (e) {
      throw Exception(e.message ?? "Network Error");
    }
  }

  @override
  Future<VideoPlayerModel> getMovieTrailer(String movieId) async {
    try {
      final response = await dio.get(
        "${Constants.trailerUrl}/$movieId/videos",
        options: Options(
          headers: {"Authorization": "Bearer ${Constants.token}"},
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        debugPrint("movie data ${response.data}");
        return VideoPlayerModel.fromJson(response.data);
      } else {
        throw Exception(response.statusMessage);
      }
    } on DioException catch (e) {
      throw Exception(e.message ?? "Network Error");
    }
  }
}
