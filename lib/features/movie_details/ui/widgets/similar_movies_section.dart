import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/core/localization/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:watch4me/core/app_routes/app_routes.dart';
import 'package:watch4me/features/movies/domain/entities/movie_entity.dart';
import 'package:watch4me/features/movie_details/ui/widgets/similar_movie_card.dart';

class SimilarMoviesSection extends StatelessWidget {
  final List<MovieEntity> movies;

  const SimilarMoviesSection({
    super.key,
    required this.movies,
  });

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.similar,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: movies.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.68,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
          ),
          itemBuilder: (context, index) {
            final movie = movies[index];
            return SimilarMovieCard(
              movie: movie,
              onTap: () {
                Navigator.push(
                  context,
                  AppRoutes.movieDetails(movie.id),
                );
              },
            );
          },
        ),
      ],
    );
  }
}
