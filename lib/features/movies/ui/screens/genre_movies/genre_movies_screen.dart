import 'package:flutter/material.dart';
import 'package:watch4me/core/localization/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/features/movies/ui/screens/genre_movies/cubit/genre_movies_cubit.dart';
import 'package:watch4me/features/movies/ui/screens/genre_movies/cubit/genre_movies_state.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/home_tab/widgets/movie_card.dart';

/// All movies of one genre, opened from "See more" on Home.
class GenreMoviesScreen extends StatelessWidget {
  final String genre;
  final String title;

  const GenreMoviesScreen({
    super.key,
    required this.genre,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          tooltip: AppLocalizations.of(context)!.back,
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: BlocBuilder<GenreMoviesCubit, GenreMoviesState>(
        builder: (context, state) {
          if (state is GenreMoviesError) {
            return _Message(
              text: AppLocalizations.of(context)!.moviesLoadFailed,
              actionLabel: AppLocalizations.of(context)!.tryAgain,
              onAction: () => context.read<GenreMoviesCubit>().load(genre),
            );
          }
          if (state is! GenreMoviesLoaded) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.movies.isEmpty) {
            return _Message(
                text: AppLocalizations.of(context)!.noMoviesInGenre);
          }
          return NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              // Fetch the next page before the user reaches the end.
              if (notification.metrics.extentAfter < 800) {
                context.read<GenreMoviesCubit>().loadMore();
              }
              return false;
            },
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  sliver: SliverGrid.builder(
                    itemCount: state.movies.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.68,
                    ),
                    itemBuilder: (context, index) =>
                        MovieCard(movie: state.movies[index], borderRadius: 14),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 72,
                    child: state.isLoadingMore
                        ? const Center(
                            child: SizedBox(
                              width: 24,
                              height: 24,
                              child:
                                  CircularProgressIndicator(strokeWidth: 2.5),
                            ),
                          )
                        : null,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Message extends StatelessWidget {
  final String text;
  final String? actionLabel;
  final VoidCallback? onAction;

  const _Message({required this.text, this.actionLabel, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 15,
                height: 1.5,
              ),
            ),
            if (actionLabel != null) ...[
              const SizedBox(height: 12),
              TextButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}
