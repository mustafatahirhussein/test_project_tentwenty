import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_project_tentwenty/features/movie/presentation/bloc/movie_bloc.dart';
import 'package:test_project_tentwenty/features/movie/presentation/pages/movie_list_view.dart';
import 'package:test_project_tentwenty/injection_container.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MovieBloc(sl())..fetchUpcomingMovies(),
      child: MaterialApp(
          home: MovieListView(),
        ),
    );
  }
}