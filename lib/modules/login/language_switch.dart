import 'package:flutter/material.dart';
import 'package:watch4me/core/app_assets/app_assets.dart';
import 'package:watch4me/core/theme/app_colors.dart';

class LanguageSwitch extends StatelessWidget {
  const LanguageSwitch({
    super.key,
    required this.isEnglish,
    required this.onChanged,
  });

  final bool isEnglish;
  final ValueChanged<bool> onChanged;

  static const double _slotSize = 36;
  static const double _flagSize = 26;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 84,
        height: 44,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.field,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.stroke),
        ),
        child: Stack(
          children: [
            // Flags stay left-to-right so they don't swap sides in Arabic.
            Row(
              textDirection: TextDirection.ltr,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _flag(AppAssets.usFlag, 'English', () => onChanged(true)),
                _flag(AppAssets.egFlag, 'Arabic', () => onChanged(false)),
              ],
            ),

            // Blush ring around the selected flag.
            IgnorePointer(
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,
                alignment: isEnglish
                    ? Alignment.centerLeft
                    : Alignment.centerRight,
                child: Container(
                  width: _slotSize,
                  height: _slotSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primary, width: 2),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _flag(String asset, String label, VoidCallback onTap) {
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          width: _slotSize,
          height: _slotSize,
          child: Center(
            child: ClipOval(
              child: Image.asset(
                asset,
                width: _flagSize,
                height: _flagSize,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
