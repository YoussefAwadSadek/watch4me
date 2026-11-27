import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:watch4me/core/app_routes/app_routes.dart';
import 'package:watch4me/core/services/services_locator.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/features/movie_details/domain/usecase/add_bookmark_usecase.dart';
import 'package:watch4me/features/movie_details/domain/usecase/is_bookmarked_usecase.dart';
import 'package:watch4me/features/movie_details/domain/usecase/remove_bookmark_usecase.dart';
import 'package:watch4me/features/movie_details/domain/entities/movie_details_entity.dart';

class MovieDetailsHeader extends StatefulWidget {
  final MovieDetailsEntity movie;

  const MovieDetailsHeader({
    super.key,
    required this.movie,
  });

  @override
  State<MovieDetailsHeader> createState() => _MovieDetailsHeaderState();
}

class _MovieDetailsHeaderState extends State<MovieDetailsHeader> {
  bool isBookmarked = false;
  bool isLoadingStatus = true;
  bool isToggling = false;

  @override
  void initState() {
    super.initState();
    _checkBookmarkStatus();
  }

  @override
  void didUpdateWidget(covariant MovieDetailsHeader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.movie.id != widget.movie.id) {
      _checkBookmarkStatus();
    }
  }

  Future<void> _checkBookmarkStatus() async {
    setState(() {
      isLoadingStatus = true;
    });

    final bookmarked = await getIt<IsBookmarkedUseCase>()(widget.movie.id);

    if (mounted) {
      setState(() {
        isBookmarked = bookmarked;
        isLoadingStatus = false;
      });
    }
  }

  Future<void> _toggleBookmark() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please log in to bookmark movies'),
          backgroundColor: AppColors.red,
        ),
      );
      return;
    }

    if (isToggling) return;

    setState(() {
      isToggling = true;
    });

    try {
      if (isBookmarked) {
        await getIt<RemoveBookmarkUseCase>()(widget.movie.id);
        if (mounted) {
          setState(() {
            isBookmarked = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Removed from Watchlist'),
              duration: Duration(seconds: 2),
            ),
          );
        }
      } else {
        await getIt<AddBookmarkUseCase>()(widget.movie);
        if (mounted) {
          setState(() {
            isBookmarked = true;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Added to Watchlist'),
              duration: Duration(seconds: 2),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to update bookmark: ${e.toString()}'),
            backgroundColor: AppColors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          isToggling = false;
        });
      }
    }
  }

  void _watchTrailer() {
    if (widget.movie.ytTrailerCode.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No trailer available for this movie')),
      );
      return;
    }

    Navigator.push(context, AppRoutes.trailer(widget.movie.ytTrailerCode));
  }

  @override
  Widget build(BuildContext context) {
    final posterUrl = widget.movie.largeCoverImage.isNotEmpty
        ? widget.movie.largeCoverImage
        : widget.movie.mediumCoverImage;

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
            // Top Dark Gradient Overlay for controls visibility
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
            // Top Bar: Back & Bookmark Buttons
            Positioned(
              top: 12,
              left: 12,
              right: 12,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: AppColors.white,
                      size: 22,
                    ),
                    onPressed: () => Navigator.maybePop(context),
                  ),
                  IconButton(
                    icon: isToggling
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.yellow,
                            ),
                          )
                        : Icon(
                            isBookmarked
                                ? Icons.bookmark
                                : Icons.bookmark_border,
                            color: isBookmarked
                                ? AppColors.yellow
                                : AppColors.white,
                            size: 26,
                          ),
                    onPressed: _toggleBookmark,
                  ),
                ],
              ),
            ),
            // Center Play Button Overlay
            Positioned.fill(
              child: Center(
                child: GestureDetector(
                  onTap: _watchTrailer,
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
                    widget.movie.title,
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
                  if (widget.movie.year > 0) ...[
                    const SizedBox(height: 6),
                    Text(
                      '${widget.movie.year}',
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
            onPressed: _watchTrailer,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Watch',
              style: TextStyle(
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
