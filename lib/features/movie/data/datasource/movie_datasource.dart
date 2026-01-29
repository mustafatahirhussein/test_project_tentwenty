import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:test_project_tentwenty/core/constants/constants.dart';
import 'package:test_project_tentwenty/features/movie/domain/entities/movie_entity.dart';

abstract class MovieRemoteDataSource {
  Future<UpcomingMovieEntity> getUpcomingMovies();
}

class MovieDatasourceImpl implements MovieRemoteDataSource {
  final Dio dio;
  MovieDatasourceImpl({required this.dio});
  
  @override
  Future<UpcomingMovieEntity> getUpcomingMovies() async {
    try{
      final response = await dio.get(Constants.movies, options: Options(
        headers: {
          "Authorization": "Bearer ${Constants.token}",
        },
      ));

      if(response.statusCode == 200 && response.data != null) {

        debugPrint(
          "movie data ${response.data}",
        );
        return UpcomingMovieEntity.fromJson(response.data);
      }
      else {
        throw Exception(response.statusMessage);
      }
    }
    on DioException catch (e) {
      throw Exception(e.message ?? "Network Error");
    }
  }

}