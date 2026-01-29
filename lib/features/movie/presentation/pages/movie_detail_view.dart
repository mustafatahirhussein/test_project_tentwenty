import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:test_project_tentwenty/core/constants/constants.dart';
import 'package:test_project_tentwenty/core/extensions/padding_ext.dart';
import 'package:test_project_tentwenty/core/theme/app_colors.dart';
import 'package:test_project_tentwenty/features/movie/domain/entities/movie_entity.dart';
import 'package:test_project_tentwenty/features/movie/presentation/bloc/movie_bloc.dart';
import 'package:test_project_tentwenty/features/movie/presentation/bloc/movie_state.dart';
import 'package:test_project_tentwenty/features/movie/presentation/widgets/movie_player.dart';
import 'package:test_project_tentwenty/injection_container.dart';
import 'package:test_project_tentwenty/shared/widgets/app_button.dart';
import 'package:test_project_tentwenty/shared/widgets/app_network_image.dart';
import 'package:test_project_tentwenty/shared/widgets/app_text.dart';

class MovieDetailView extends StatefulWidget {
  const MovieDetailView({super.key, this.movie});
  final Results? movie;

  @override
  State<MovieDetailView> createState() => _MovieDetailViewState();
}

class _MovieDetailViewState extends State<MovieDetailView> {
  bool _isPlayerReady = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MovieBloc>(
      create: (context) => sl<MovieBloc>()..getMovieTrailer(widget.movie!.id.toString()),
      child: BlocBuilder<MovieBloc, MovieState>(
        builder: (context, state) {
          String? videoKey;
          if (state is TrailerSuccess) {

            videoKey = state.model.results?.firstWhere(
              (v) => v.type == 'Trailer', 
              orElse: () => state.model.results!.first
            ).key;
          }

          return Scaffold(
            extendBodyBehindAppBar: true,
            extendBody: true,
            appBar: AppBar(
              leading: IconButton(
                icon: Icon(Icons.arrow_back_ios, color: AppColors.white),
                onPressed: () => context.canPop() ? context.pop() : context.go('/'),
              ),
              title: AppText(label: "Watch", color: AppColors.white),
              elevation: 0,
              backgroundColor: Colors.transparent,
            ),
            body: SingleChildScrollView(
              child: Column(
                children: [

                  SizedBox(
                    height: 60.sh,
                    width: double.infinity,
                    child: Stack(
                      children: [

                        if (_isPlayerReady && videoKey != null)
                          Column(
                            crossAxisAlignment: .start,
                            children: [
                              MovieVideoPlayer(youtubeKey: videoKey),
                               AppButton(label: 'Done', onTap: () {
                                setState(() {
                                  _isPlayerReady = false;
                                });
                               }).applyPadding(),
                            ],
                          )
                        else
                          AppNetworkImage(
                            url: "${Constants.movieImageUrl}${widget.movie?.posterPath}",
                            height: 60.sh,
                          ),

                        if (!_isPlayerReady)
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [Colors.transparent, AppColors.black.withValues(alpha: 0.7)],
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  AppText(
                                    label: "In theaters ${widget.movie?.releaseDate}",
                                    color: AppColors.white,
                                    fontWeight: FontWeight.bold,
                                  ).applyPadding(h: 0, v: 2.h),
                                  
                                  AppButton(label: 'Get Tickets', onTap: () {}),
                                  
                                  AppButton(
                                    label: 'Watch Trailer',
                                    transparent: true,
                                    onTap: () {
                                      if (videoKey != null) {
                                        setState(() => _isPlayerReady = true);
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(content: Text("Trailer not available")),
                                        );
                                      }
                                    },
                                  ).applyPadding(h: 0, v: 0.5.h),
                                ],
                              ).applyPadding(h: 10.sw, v: 5.h),
                            ),
                          ),
                      ],
                    ),
                  ),

                  Column(
                    crossAxisAlignment: .start,
                    children: [
                      AppText(label: 'Genres', fontSize: 17.sp, fontWeight: FontWeight.w500),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children: widget.movie?.genreIds?.map((e) {
                              return Chip(
                                label: AppText(label: e.toString()),
                                backgroundColor: AppColors.lightBlue,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              );
                            }).toList() ?? [],
                      ),
                      Divider(color: AppColors.lightGrey.withValues(alpha: 0.1)).applyPadding(h: 0, v: 2.h),
                      AppText(label: 'Overview', fontSize: 17.sp, fontWeight: FontWeight.w500).applyPadding(h: 0, v: 1.h),
                      AppText(label: widget.movie?.overview ?? ""),
                      const SizedBox(height: 100), // Space for bottom extendBody
                    ],
                  ).applyPadding(h: 5.sw, v: 2.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}