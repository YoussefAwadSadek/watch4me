import 'package:flutter/material.dart';
import 'package:watch4me/core/localization/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/core/app_routes/app_routes.dart';
import 'package:watch4me/core/services/services_locator.dart';
import 'package:watch4me/core/utils/app_assets.dart';
import 'package:watch4me/features/movies/data/models/movie_model.dart'
    as home_model;
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/home_tab/cubit/home_cubit.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/home_tab/models/home_movie_model.dart'
    as ui_model;
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/home_tab/widgets/banner_carousel.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/home_tab/widgets/movies_horizontal_list.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/home_tab/widgets/section_header.dart';

class HomeTabBody extends StatefulWidget {
  const HomeTabBody({super.key});

  @override
  State<HomeTabBody> createState() => _HomeTabBodyState();
}

class _HomeTabBodyState extends State<HomeTabBody> {
  ui_model.MovieModel? selectedMovie;
  bool isBackgroundReady = false;

  Future<void> _prepareBackground(
    BuildContext context,
    ui_model.MovieModel movie,
  ) async {
    try {
      await precacheImage(
        NetworkImage(movie.backgroundUrl),
        context,
      );

      if (!mounted) return;

      setState(() {
        selectedMovie = movie;
        isBackgroundReady = true;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        selectedMovie = movie;
        isBackgroundReady = true;
      });
    }
  }

  home_model.MovieModel _convertMovie(dynamic movie) {
    return home_model.MovieModel(
      id: movie.id,
      titleEnglish: movie.titleEnglish,
      titleLong: movie.titleLong,
      title: movie.title,
      year: movie.year,
      runtime: movie.runtime,
      rating: movie.rating,
      summary: movie.summary,
      descriptionFull: movie.descriptionFull,
      genres: movie.genres,
      backgroundImage: movie.backgroundImage,
      backgroundImageOriginal: movie.backgroundImageOriginal,
      smallCoverImage: movie.smallCoverImage,
      mediumCoverImage: movie.mediumCoverImage,
      largeCoverImage: movie.largeCoverImage,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HomeCubit>()..getMovies(),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is! HomeSuccess) {
            return const SizedBox.shrink();
          }

          final uiMovies = state.movies.map((movie) {
            return ui_model.MovieModel(
              id: movie.id.toString(),
              imageUrl: movie.largeCoverImage,
              rating: movie.rating.toStringAsFixed(1),
              title: movie.title,
              backgroundUrl: movie.largeCoverImage,
              genres: movie.genres,
            );
          }).toList();

          final homeMovies = state.movies.map(_convertMovie).toList();

          final actionMovies = state.actionMovies.map(_convertMovie).toList();

          final romanceMovies = state.romanceMovies.map(_convertMovie).toList();

          final dramaMovies = state.dramaMovies.map(_convertMovie).toList();

          final horrorMovies = state.horrorMovies.map(_convertMovie).toList();

          if (uiMovies.isNotEmpty && selectedMovie == null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted && selectedMovie == null) {
                _prepareBackground(
                  context,
                  uiMovies.first,
                );
              }
            });
          }

          return _buildHomeContent(
            uiMovies,
            homeMovies,
            actionMovies,
            romanceMovies,
            dramaMovies,
            horrorMovies,
          );
        },
      ),
    );
  }

  Widget _buildHomeContent(
    List<ui_model.MovieModel> movies,
    List<home_model.MovieModel> homeMovies,
    List<home_model.MovieModel> actionMovies,
    List<home_model.MovieModel> romanceMovies,
    List<home_model.MovieModel> dramaMovies,
    List<home_model.MovieModel> horrorMovies,
  ) {
    if (movies.isNotEmpty && !isBackgroundReady) {
      return const Scaffold(
        backgroundColor: AppColors.homeBackground,
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final List<home_model.MovieModel> banners = homeMovies;

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.homeBackground,
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Positioned.fill(
                    child: selectedMovie != null
                        ? Image.network(
                            selectedMovie!.backgroundUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const SizedBox.expand();
                            },
                          )
                        : const SizedBox.expand(),
                  ),
                  Positioned.fill(
                    child: Container(
                      color: AppColors.black.withValues(alpha: 0.55),
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.homeBackgroundTranslucent,
                            AppColors.transparent,
                            AppColors.homeBackground,
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: [0.0, 0.4, 1.0],
                        ),
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      const SizedBox(height: 10),
                      _buildHeaderGraphic(
                        assetPath: AppAssets.availableNow,
                        height: 55,
                      ),
                      const SizedBox(height: 12),
                      BannerCarousel(
                        movies: banners,
                        onMovieChanged: (movie) {
                          final selected = movies.where(
                            (uiMovie) => uiMovie.id == movie.id.toString(),
                          );

                          if (selected.isNotEmpty) {
                            setState(() {
                              selectedMovie = selected.first;
                            });
                          }
                        },
                        onMovieTap: (movie) {
                          Navigator.push(
                            context,
                            AppRoutes.movieDetails(movie.id),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildHeaderGraphic(
                        assetPath: AppAssets.watchNow,
                        height: 65,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SectionHeader(
                title: AppLocalizations.of(context)!.sectionAction,
                onSeeMoreTap: () => Navigator.push(
                  context,
                  AppRoutes.genreMovies(
                    genre: 'action',
                    title: AppLocalizations.of(context)!.sectionAction,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              MoviesHorizontalList(
                movies: actionMovies,
              ),
              const SizedBox(height: 24),
              SectionHeader(
                title: AppLocalizations.of(context)!.sectionRomance,
                onSeeMoreTap: () => Navigator.push(
                  context,
                  AppRoutes.genreMovies(
                    genre: 'romance',
                    title: AppLocalizations.of(context)!.sectionRomance,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              MoviesHorizontalList(
                movies: romanceMovies,
              ),
              const SizedBox(height: 24),
              SectionHeader(
                title: AppLocalizations.of(context)!.sectionDrama,
                onSeeMoreTap: () => Navigator.push(
                  context,
                  AppRoutes.genreMovies(
                    genre: 'drama',
                    title: AppLocalizations.of(context)!.sectionDrama,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              MoviesHorizontalList(
                movies: dramaMovies,
              ),
              const SizedBox(height: 24),
              SectionHeader(
                title: AppLocalizations.of(context)!.sectionHorror,
                onSeeMoreTap: () => Navigator.push(
                  context,
                  AppRoutes.genreMovies(
                    genre: 'horror',
                    title: AppLocalizations.of(context)!.sectionHorror,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              MoviesHorizontalList(
                movies: horrorMovies,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderGraphic({
    required String assetPath,
    required double height,
  }) {
    return Center(
      child: Image.asset(
        assetPath,
        height: height,
        fit: BoxFit.contain,
      ),
    );
  }
}
