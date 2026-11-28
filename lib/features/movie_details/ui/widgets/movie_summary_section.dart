import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/core/localization/app_localizations.dart';
import 'package:flutter/material.dart';

class MovieSummarySection extends StatelessWidget {
  final String summary;

  const MovieSummarySection({
    super.key,
    required this.summary,
  });

  @override
  Widget build(BuildContext context) {
    if (summary.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.summary,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          summary,
          // Plot summaries from the movie API are English: keep them
          // left-to-right so punctuation stays put in the Arabic layout.
          textDirection: TextDirection.ltr,
          style: const TextStyle(
            color: AppColors.white70,
            fontSize: 14,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
