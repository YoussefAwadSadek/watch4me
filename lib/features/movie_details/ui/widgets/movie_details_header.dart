import 'package:flutter/material.dart';
import 'package:watch4me/core/localization/app_localizations.dart';
import 'package:watch4me/core/app_routes/app_routes.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/features/movie_details/domain/entities/movie_details_entity.dart';

/// Poster, play button, title and Watch button. The back and bookmark
/// buttons live in DetailsTopBar, pinned above the scrolling page.
class MovieDetailsHeader extends StatelessWidget {
  final MovieDetailsEntity movie;

  const MovieDetailsHeader({
    super.key,
    required this.movie,
  });

  void _watchTrailer(BuildContext context) {
    if (movie.ytTrailerCode.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.noTrailer)),
      );
      return;
    }

    Navigator.push(context, AppRoutes.trailer(movie.ytTrailerCode));
  }

  @override
  Widget build(BuildContext context) {
    final posterUrl = movie.largeCoverImage.isNotEmpty
        ? movie.largeCoverImage
        : movie.mediumCoverImage;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Stack(
          children: [
            // Poster Image Container
            Container(
              height: 480,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withValues(alpha: 0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  posterUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: AppColors.surface,
                    child: const Icon(
                      Icons.movie,
                      color: AppColors.white38,
                      size: 64,
                    ),
                  ),
                ),
              ),
            ),
            // Top Dark Gradient Overlay behind the pinned top bar
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 100,
              child: Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  gradient: LinearGradient(
                    colors: [AppColors.backgroundScrim, Colors.transparent],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
            // Bottom Dark Gradient Overlay for title & text visibility
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: 220,
              child: Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      AppColors.backgroundFade,
                      AppColors.background
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
            // Center Play Button Overlay
            Positioned.fill(
              child: Center(
                child: GestureDetector(
                  onTap: () => _watchTrailer(context),
                  child: Container(
                    width: 65,
                    height: 65,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.shadowBlack,
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.play_arrow_rounded,
                      color: AppColors.white,
                      size: 42,
                    ),
                  ),
                ),
              ),
            ),
            // Bottom Overlay Content: Title & Year
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Column(
                children: [
                  Text(
                    movie.title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  if (movie.year > 0) ...[
                    const SizedBox(height: 6),
                    Text(
                      '${movie.year}',
                      style: const TextStyle(
                        color: AppColors.white70,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Watch Button
        SizedBox(
          height: 48,
          child: ElevatedButton(
            onPressed: () => _watchTrailer(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              AppLocalizations.of(context)!.watch,
              style: const TextStyle(
                color: AppColors.onPrimary,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
