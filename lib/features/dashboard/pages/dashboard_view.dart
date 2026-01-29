import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';
import 'package:test_project_tentwenty/core/theme/app_colors.dart';
import 'package:test_project_tentwenty/features/movie/presentation/bloc/movie_bloc.dart';
import 'package:test_project_tentwenty/features/movie/presentation/pages/movie_list_view.dart';
import 'package:test_project_tentwenty/gen/assets.gen.dart';
import 'package:test_project_tentwenty/injection_container.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _AppState();
}

class _AppState extends State<DashboardView> {
  final ValueNotifier<int> _selectedPage = ValueNotifier(0);

  late List<Widget> pages;

  @override
  void initState() {
    pages = [
      emptyScreen("Dashboard"),
      MovieListView(),
      emptyScreen("Media Library"),
      emptyScreen("More"),
    ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MovieBloc(sl())..fetchUpcomingMovies(),
      child: ValueListenableBuilder(
        valueListenable: _selectedPage,
        builder: (context, value, child) {
          return Sizer(
            builder: (context, orienation, screenType) {
              return Scaffold(
                  body: pages[value],
                  bottomNavigationBar: ClipRRect(
                    borderRadius: .only(
                        topLeft: .circular(24),
                        topRight: .circular(24)
                      ),
                    child: SizedBox(
                      height: 10.sh,
                      child: BottomNavigationBar(
                        backgroundColor: AppColors.navigationBar,
                        type: .fixed,
                        currentIndex: value,
                        onTap: (val) => _selectedPage.value = val,
                        selectedItemColor: AppColors.white,
                        unselectedItemColor: AppColors.lightGrey,
                        selectedLabelStyle: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                        unselectedLabelStyle: const TextStyle(fontSize: 12),
                    
                        items: [
                          _buildNavItem(
                            Assets.svg.dashboard,
                            'Dashboard',
                            0,
                            value,
                          ),
                          _buildNavItem(Assets.svg.watch, 'Watch', 1, value),
                          _buildNavItem(
                            Assets.svg.media,
                            'Media Library',
                            2,
                            value,
                          ),
                          _buildNavItem(Assets.svg.more, 'More', 3, value),
                        ],
                      ),
                    ),
                  ),
                );
            },
          );
        },
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(
    SvgGenImage assetsvg,
    String label,
    int index,
    int currentIndex,
  ) {
    final bool isSelected = index == currentIndex;
    final Color color = isSelected ? AppColors.white : AppColors.lightGrey;

    return BottomNavigationBarItem(
      icon: assetsvg.svg(
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        height: 16,
      ),
      label: label,
    );
  }

  Widget emptyScreen(String label) => Center(child: Text(label));
}
