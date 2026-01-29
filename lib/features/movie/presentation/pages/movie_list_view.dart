import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:test_project_tentwenty/core/constants/constants.dart';
import 'package:test_project_tentwenty/core/extensions/padding_ext.dart';
import 'package:test_project_tentwenty/core/routing/app_router.dart';
import 'package:test_project_tentwenty/core/theme/app_colors.dart';
import 'package:test_project_tentwenty/features/movie/presentation/bloc/movie_bloc.dart';
import 'package:test_project_tentwenty/features/movie/presentation/bloc/movie_state.dart';
import 'package:test_project_tentwenty/gen/assets.gen.dart';
import 'package:test_project_tentwenty/shared/widgets/app_network_image.dart';
import 'package:test_project_tentwenty/shared/widgets/app_text.dart';
import 'package:test_project_tentwenty/shared/widgets/loading_indicator.dart';

class MovieListView extends StatelessWidget {
  const MovieListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<MovieBloc, MovieState>(
        builder: (context, state) {
          if (state is MovieLoadingState) {
            return LoadingIndicator();
          } else if (state is MovieSuccessState) {
            return Column(
              children: [
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    AppText(label: 'Watch'),

                    Assets.svg.search.svg(),
                  ],
                ).applyPadding(),

                Expanded(
                  child: Container(
                    decoration: BoxDecoration(color: AppColors.grey),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: state.model.results?.length ?? 0,
                      itemBuilder: (context, index) {
                        return Stack(
                          fit: .loose,
                          clipBehavior: .none,
                          children: [
                            GestureDetector(
                              onTap: () => context.push(AppRouter.movieDetails, extra: state.model.results?[index]),
                              child: ClipRRect(
                                borderRadius: .circular(3.sw),
                                child: AppNetworkImage(
                                  url:
                                      "${Constants.movieImageUrl}${state.model.results?[index].posterPath}",
                                      height: 28.sh,
                                ),
                              ),
                            ),

                            Positioned(bottom: 15,left: 15,child: SizedBox(width: 300,child: AppText(label: "${state.model.results?[index].title}", color: AppColors.white,))),
                          ],
                        );
                    
                      },separatorBuilder: (context, _) => SizedBox(height: 20,),
                    ).applyPadding(v: 1.sh),
                  ),
                ),
              ],
            );
          } else if (state is MovieFailuretate) {
            return Text(state.error);
          } else {
            return SizedBox.shrink();
          }
        },
      ),
    );
  }
}
