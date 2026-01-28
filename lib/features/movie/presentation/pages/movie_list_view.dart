import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_project_tentwenty/core/constants/constants.dart';
import 'package:test_project_tentwenty/features/movie/presentation/bloc/movie_bloc.dart';
import 'package:test_project_tentwenty/features/movie/presentation/bloc/movie_state.dart';
import 'package:test_project_tentwenty/shared/widgets/loading_indicator.dart';

class MovieListView extends StatelessWidget {
  const MovieListView({super.key});

  @override
  Widget build(BuildContext context) {

return Scaffold(
          appBar: AppBar(),
          body: BlocBuilder<MovieBloc, MovieState>(
      builder: (context, state) {
        if(state is MovieLoadingState) {
          return LoadingIndicator();
        }
          else if(state is MovieSuccessState) {
          return ListView.builder(
            shrinkWrap: true,
            itemCount: state.model.results?.length,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  Image.network(
                    "${Constants.movieImageUrl}${state.model.results?[index].posterPath}",
                  ),
                  Text("data ${state.model.results?[index].originalTitle}"),
                ],
              );
            },
          );
        }
        else if(state is MovieFailuretate) {
   return Text(state.error);
        }
        else {
          return SizedBox.shrink();
        }
      },
    ),
        );

  }
}