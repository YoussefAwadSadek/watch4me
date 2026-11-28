import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch4me/core/app_routes/app_routes.dart';
import 'package:watch4me/core/localization/app_localizations.dart';
import 'package:watch4me/core/services/services_locator.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/core/utils/app_assets.dart';
import 'package:watch4me/core/utils/app_styles.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/profile_tab/cubit/profile_cubit.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/profile_tab/cubit/profile_state.dart';
import 'package:watch4me/core/widgets/custom_button.dart';
import 'package:watch4me/core/widgets/custom_text_field.dart';
import 'package:watch4me/core/widgets/language_toggle.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<StatefulWidget> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  bool isLoading = true;

  final List<String> avatars = [
    AppAssets.avatar1,
    AppAssets.avatar2,
    AppAssets.avatar3,
    AppAssets.avatar4,
    AppAssets.avatar5,
    AppAssets.avatar6,
    AppAssets.avatar7,
    AppAssets.avatar8,
    AppAssets.avatar9,
  ];

  int selectedAvatar = 0;

  void _showNotificationMessage({
    required String message,
    required Color color,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
      ),
    );
  }

  void _showAvatarBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surfaceColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: GridView.builder(
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: avatars.length,
            itemBuilder: (context, index) {
              final bool isSelected = selectedAvatar == index;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedAvatar = index;
                  });
                  Navigator.pop(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primaryYellow.withValues(alpha: 0.4)
                        : AppColors.surfaceColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.primaryYellow,
                      width: 1,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CircleAvatar(
                      backgroundImage: AssetImage(avatars[index]),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProfileCubit>(
      create: (context) => getIt<ProfileCubit>()..fetchUserData(),
      child: Builder(
        builder: (context) {
          final l10n = AppLocalizations.of(context)!;

          return BlocConsumer<ProfileCubit, ProfileState>(
            listener: (context, state) {
              if (state is ProfileSuccess && state.user != null) {
                nameController.text = state.user!.name;
                phoneController.text = state.user!.phone;
                setState(() {
                  selectedAvatar = state.user!.avatarIndex;
                });
              } else if (state is ProfileSuccess) {
                _showNotificationMessage(
                  message: l10n.profileUpdatedSuccessfully,
                  color: AppColors.green,
                );
              } else if (state is ProfileDeleted) {
                _showNotificationMessage(
                  message: l10n.accountDeletedSuccessfully,
                  color: AppColors.red,
                );
                Navigator.of(context)
                    .pushAndRemoveUntil(AppRoutes.login(), (_) => false);
              } else if (state is ProfileError) {
                _showNotificationMessage(
                  message: state.message,
                  color: AppColors.red,
                );
              }
            },
            builder: (context, state) {
              if (state is ProfileLoading) {
                return const Scaffold(
                  backgroundColor: AppColors.darkBackground,
                  body: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              return Scaffold(
                backgroundColor: AppColors.darkBackground,
                appBar: AppBar(
                  backgroundColor: AppColors.darkBackground,
                  leading: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back,
                        color: AppColors.primaryYellow),
                  ),
                  title: TextButton(
                    onPressed: _showAvatarBottomSheet,
                    child: Text(
                      l10n.pickAvatar,
                      style: const TextStyle(
                        color: AppColors.primaryYellow,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  centerTitle: true,
                ),
                body: SafeArea(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage(avatars[selectedAvatar]),
                        ),
                        const SizedBox(height: 8),
                        const SizedBox(height: 30),
                        CustomTextField(
                          controller: nameController,
                          icon: Icons.person_outline,
                          hintText: l10n.name,
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          controller: phoneController,
                          icon: Icons.phone_outlined,
                          hintText: l10n.phoneNumber,
                        ),
                        const SizedBox(height: 16),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 18),
                          decoration: BoxDecoration(
                            color: AppColors.darkBackground,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(l10n.resetPassword,
                              style: AppStyles.bodyStyle),
                        ),
                        const SizedBox(height: 12),
                        // Language can also be changed after signing in.
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: AppColors.darkBackground,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(l10n.language,
                                    style: AppStyles.bodyStyle),
                              ),
                              const AppLanguageToggle(),
                            ],
                          ),
                        ),
                        const SizedBox(height: 190),
                        CustomButton(
                          backgroundColor: AppColors.red,
                          onPressed: () {
                            context.read<ProfileCubit>().deleteAccount();
                          },
                          text: l10n.deleteAccount,
                          textColor: AppColors.onPrimary,
                        ),
                        const SizedBox(height: 16),
                        CustomButton(
                          backgroundColor: AppColors.primaryYellow,
                          onPressed: () {
                            context.read<ProfileCubit>().updateProfile(
                                  name: nameController.text,
                                  phone: phoneController.text,
                                  avatarIndex: selectedAvatar,
                                );
                          },
                          text: l10n.updateData,
                          textColor: AppColors.surfaceColor,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
