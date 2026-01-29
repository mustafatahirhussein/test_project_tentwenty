import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:test_project_tentwenty/core/constants/constants.dart';
import 'package:test_project_tentwenty/core/extensions/padding_ext.dart';
import 'package:test_project_tentwenty/core/theme/app_colors.dart';
import 'package:test_project_tentwenty/features/movie/domain/entities/movie_entity.dart';
import 'package:test_project_tentwenty/shared/widgets/app_button.dart';
import 'package:test_project_tentwenty/shared/widgets/app_network_image.dart';
import 'package:test_project_tentwenty/shared/widgets/app_text.dart';

class MovieDetailView extends StatelessWidget {
  const MovieDetailView({super.key, this.movie});

  final Results? movie;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => context.pop(),
          child: Icon(Icons.arrow_back_ios, color: AppColors.white),
        ),
        title: AppText(label: "Watch", color: AppColors.white),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              fit: .loose,
              clipBehavior: .none,
              children: [
                AppNetworkImage(
                  url: "${Constants.movieImageUrl}${movie?.posterPath}",
                  height: 60.sh,
                ),

                Positioned.fill(
                  top: 28.sh,
                  left: 10.sw,
                  right: 10.sw,
                  child: Align(
                    alignment: .center,
                    child: Column(
                      mainAxisAlignment: .center,
                      children: [
                        AppText(
                          label: "In theaters ${movie?.releaseDate}",
                          color: AppColors.white,
                        ).applyPadding(h: 0, v: 5),

                        AppButton(label: 'Get Tickets', onTap: () {}),
                        AppButton(
                          label: 'Watch Trailer',
                          onTap: () {},
                          transparent: true,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            Column(
              crossAxisAlignment: .start,
              children: [
                AppText(label: 'Genres', fontSize: 17.sp, fontWeight: .w500,),
                Wrap(
                  children: [
                    ...movie?.genreIds?.map((e) {
                          return Chip(
                            padding: .symmetric(horizontal: 35),
                            label: AppText(label: e.toString()),
                            backgroundColor: AppColors.lightBlue,
                            shape: RoundedRectangleBorder(
                              borderRadius: .circular(8.sw),
                            ),
                          );
                        }).toList() ??
                        [],
                  ],
                ),

                Divider(
                  color: AppColors.lightGrey.withValues(alpha: 0.1),
                ).applyPadding(h: 0, v: 7),

                AppText(label: 'Overview', fontSize: 17.sp, fontWeight: .w500,).applyPadding(h: 0, v: 10),

                AppText(label: movie?.overview ?? ""),
              ],
            ).applyPadding(h: 5.sw),
          ],
        ),
      ),
    );
  }
}
