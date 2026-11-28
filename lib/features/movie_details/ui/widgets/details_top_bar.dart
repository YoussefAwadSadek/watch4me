import 'package:firebase_auth/firebase_auth.dart';
import 'package:watch4me/core/localization/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:watch4me/core/services/services_locator.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/features/movie_details/domain/entities/movie_details_entity.dart';
import 'package:watch4me/features/movie_details/domain/usecase/add_bookmark_usecase.dart';
import 'package:watch4me/features/movie_details/domain/usecase/is_bookmarked_usecase.dart';
import 'package:watch4me/features/movie_details/domain/usecase/remove_bookmark_usecase.dart';

/// Back and bookmark buttons pinned to the top of the movie details screen.
/// They sit on round velvet backdrops so they stay readable over the poster
/// and over whatever scrolls underneath.
class DetailsTopBar extends StatefulWidget {
  final MovieDetailsEntity movie;

  const DetailsTopBar({super.key, required this.movie});

  @override
  State<DetailsTopBar> createState() => _DetailsTopBarState();
}

class _DetailsTopBarState extends State<DetailsTopBar> {
  bool isBookmarked = false;
  bool isLoadingStatus = true;
  bool isToggling = false;

  @override
  void initState() {
    super.initState();
    _checkBookmarkStatus();
  }

  @override
  void didUpdateWidget(covariant DetailsTopBar oldWidget) {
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
        SnackBar(
          content: Text(AppLocalizations.of(context)!.logInToSaveWishList),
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
            SnackBar(
              content: Text(AppLocalizations.of(context)!.removedFromWishList),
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
            SnackBar(
              content: Text(AppLocalizations.of(context)!.addedToWishList),
              duration: Duration(seconds: 2),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.wishListUpdateFailed),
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

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _RoundButton(
          tooltip: AppLocalizations.of(context)!.back,
          onPressed: () => Navigator.maybePop(context),
          child: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.white,
            size: 20,
          ),
        ),
        _RoundButton(
          tooltip: isBookmarked
              ? AppLocalizations.of(context)!.removeFromWishList
              : AppLocalizations.of(context)!.addToWishList,
          onPressed: isLoadingStatus ? null : _toggleBookmark,
          child: isToggling
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Icon(
                  isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                  color: isBookmarked ? AppColors.primary : AppColors.white,
                  size: 24,
                ),
        ),
      ],
    );
  }
}

class _RoundButton extends StatelessWidget {
  final String tooltip;
  final VoidCallback? onPressed;
  final Widget child;

  const _RoundButton({
    required this.tooltip,
    required this.onPressed,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: AppColors.background.withValues(alpha: 0.6),
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox(width: 44, height: 44, child: Center(child: child)),
        ),
      ),
    );
  }
}
