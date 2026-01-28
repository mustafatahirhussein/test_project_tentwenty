import 'package:test_project_tentwenty/features/movie/domain/entities/movie_entity.dart';

class UpcomingMovieModel extends UpcomingMovieEntity {
  UpcomingMovieModel({super.dates, super.results});

  factory UpcomingMovieModel.fromEntity(UpcomingMovieEntity entity) {
    return UpcomingMovieModel(
      results: entity.results,
      dates: entity.dates,
    );
  }
}
