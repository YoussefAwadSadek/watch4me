import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/core/localization/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:watch4me/features/movie_details/domain/entities/cast_entity.dart';
import 'package:watch4me/features/movie_details/ui/widgets/cast_item.dart';

class CastSection extends StatelessWidget {
  final List<CastEntity> castList;

  const CastSection({
    super.key,
    required this.castList,
  });

  @override
  Widget build(BuildContext context) {
    if (castList.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.cast,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Column(
          children: castList.map((cast) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: CastItem(cast: cast),
            );
          }).toList(),
        ),
      ],
    );
  }
}
