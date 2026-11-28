import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch4me/core/cubit/app_cubit.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/core/utils/app_assets.dart';

/// English / Arabic switch wired to [AppCubit]: shows the current language
/// and changes it (the choice is remembered across restarts).
class AppLanguageToggle extends StatelessWidget {
  const AppLanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) => LanguageToggleButton(
        leftFlagPath: AppAssets.flagLeft,
        rightFlagPath: AppAssets.flagRight,
        isLeftSelected: state.isEnglish,
        onToggle: (isEnglish) => context
            .read<AppCubit>()
            .changeLocale(Locale(isEnglish ? 'en' : 'ar')),
      ),
    );
  }
}

class LanguageToggleButton extends StatefulWidget {
  final String leftFlagPath;
  final String rightFlagPath;
  final ValueChanged<bool>? onToggle;

  /// Which flag is selected. When null the toggle keeps its own state.
  final bool? isLeftSelected;

  const LanguageToggleButton({
    super.key,
    required this.leftFlagPath,
    required this.rightFlagPath,
    this.onToggle,
    this.isLeftSelected,
  });

  @override
  State<LanguageToggleButton> createState() => _LanguageToggleButtonState();
}

class _LanguageToggleButtonState extends State<LanguageToggleButton> {
  late bool _isLeftSelected = widget.isLeftSelected ?? true;

  @override
  void didUpdateWidget(covariant LanguageToggleButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    final selected = widget.isLeftSelected;
    if (selected != null && selected != _isLeftSelected) {
      setState(() => _isLeftSelected = selected);
    }
  }

  void _toggle() {
    setState(() => _isLeftSelected = !_isLeftSelected);
    widget.onToggle?.call(_isLeftSelected);
  }

  Widget _buildFlag(String path, bool isSelected) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 32,
      height: 32,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? AppColors.primaryYellow : AppColors.transparent,
          width: 2,
        ),
      ),
      child: ClipOval(
        child: Image.asset(
          path,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.flag, size: 16, color: AppColors.white);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.inputFill,
          border: Border.all(color: AppColors.stroke),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildFlag(widget.leftFlagPath, _isLeftSelected),
            const SizedBox(width: 8),
            _buildFlag(widget.rightFlagPath, !_isLeftSelected),
          ],
        ),
      ),
    );
  }
}
