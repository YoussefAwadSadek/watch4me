import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch4me/core/app_routes/app_routes.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/browse_tab/cubit/browse_cubit.dart';
import 'package:watch4me/features/movies/domain/entities/movie_entity.dart';

class BrowseMovieCard extends StatelessWidget {
  final MovieEntity movie;

  const BrowseMovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // 1. تسجيل الفيلم في Firebase History تلقائياً
        context.read<BrowseCubit>().addToHistory(movie);

        // 2. الانتقال لشاشة التفاصيل
        Navigator.push(context, AppRoutes.movieDetails(movie.id));
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              movie.mediumCoverImage,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: AppColors.grey,
                child: const Icon(Icons.broken_image, color: AppColors.white38),
              ),
            ),
            // Badge التقييم (مأخوذ من تصميم زميلك)
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.black.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Text(
                      '${movie.rating}',
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.star, color: AppColors.yellow, size: 14),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
