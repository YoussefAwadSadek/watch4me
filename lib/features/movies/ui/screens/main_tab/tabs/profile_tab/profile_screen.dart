import 'package:flutter/material.dart';
import 'package:watch4me/core/localization/app_localizations.dart';
import 'package:watch4me/core/app_routes/app_routes.dart';
import 'package:watch4me/core/services/services_locator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/core/utils/app_assets.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/profile_tab/cubit/profile_cubit.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/profile_tab/cubit/profile_state.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/cubit/main_layout_cubit.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/cubit/main_layout_state.dart';
import 'package:watch4me/features/movies/domain/entities/movie_entity.dart';
import 'package:watch4me/features/movies/domain/usecase/logout_usecase.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/home_tab/widgets/movie_card.dart';

class HistoryTab extends StatelessWidget {
  const HistoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
        child: Center(
          child: Text(
            AppLocalizations.of(context)!.noHistoryYet,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  static const String routeName = 'profile';

  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ProfileCubit cubit = getIt<ProfileCubit>()..fetchUserData();
  final ProfileCubit listsCubit = getIt<ProfileCubit>()
    ..getWishlistAndHistory();

  @override
  void dispose() {
    cubit.close();
    listsCubit.close();
    super.dispose();
  }

  int selectedTab = 0; // 0 = Watch List, 1 = History
  @override
  Widget build(BuildContext context) {
    return BlocListener<MainLayoutCubit, MainLayoutState>(
      listener: (context, state) {
        if (state.currentIndex == 3) listsCubit.getWishlistAndHistory();
      },
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          backgroundColor: AppColors.background,
          extendBody: true,
          body: SafeArea(
            bottom: false,
            child: CustomScrollView(
              slivers: [
                // 1. Header
                SliverToBoxAdapter(child: buildHeader()),

                // 2. Tabs (pinned: true = they stick to the top)
                SliverAppBar(
                  pinned: true,
                  primary: false,
                  toolbarHeight: 0,
                  automaticallyImplyLeading: false,
                  backgroundColor: AppColors.grey,
                  surfaceTintColor: Colors.transparent,
                  scrolledUnderElevation: 0,
                  bottom: buildTabBar(),
                ),

                // 3. Content of the selected tab
                BlocBuilder<ProfileCubit, ProfileState>(
                  bloc: listsCubit,
                  buildWhen: (_, state) =>
                      state is ProfileWishlistAndHistoryLoaded,
                  builder: (context, state) {
                    final movies = state is ProfileWishlistAndHistoryLoaded
                        ? (selectedTab == 0 ? state.wishlist : state.history)
                        : <MovieEntity>[];
                    if (movies.isEmpty) {
                      return selectedTab == 0
                          ? buildEmptyWatchList()
                          : const HistoryTab();
                    }
                    return buildMoviesGrid(movies);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------- Header ----------------

  Widget buildHeader() {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      child: Column(
        children: [
          Row(
            children: [
              // Avatar + name
              BlocBuilder<ProfileCubit, ProfileState>(
                bloc: cubit,
                builder: (context, state) {
                  final user = state is ProfileSuccess ? state.user : null;
                  final name = user?.name ?? '';
                  return SizedBox(
                    width: 112,
                    child: Column(
                      children: [
                        buildAvatar(user?.avatarIndex),
                        const SizedBox(height: 12),
                        Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(width: 16),
              Expanded(
                child: BlocBuilder<ProfileCubit, ProfileState>(
                  bloc: listsCubit,
                  buildWhen: (_, state) =>
                      state is ProfileWishlistAndHistoryLoaded,
                  builder: (context, state) {
                    final loaded = state is ProfileWishlistAndHistoryLoaded;
                    return Row(
                      children: [
                        Expanded(
                          child: buildStatItem(
                            loaded ? '${state.wishlist.length}' : '0',
                            AppLocalizations.of(context)!.wishList,
                            Icons.bookmark_rounded,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: buildStatItem(
                            loaded ? '${state.history.length}' : '0',
                            AppLocalizations.of(context)!.history,
                            Icons.history_rounded,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: buildButton(
                  text: AppLocalizations.of(context)!.editProfile,
                  icon: Icons.edit_rounded,
                  onPressed: () async {
                    await Navigator.push(context, AppRoutes.updateProfile());
                    cubit.fetchUserData();
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: buildButton(
                  text: AppLocalizations.of(context)!.logOut,
                  icon: Icons.logout_rounded,
                  isOutlined: true,
                  onPressed: logout,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// The chosen avatar inside a blush ring; a person icon while loading.
  Widget buildAvatar(int? avatarIndex) {
    final hasAvatar = avatarIndex != null &&
        avatarIndex >= 0 &&
        avatarIndex < AppAssets.allAvatars.length;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.primary, width: 2.5),
      ),
      child: CircleAvatar(
        radius: 44,
        backgroundColor: AppColors.field,
        backgroundImage:
            hasAvatar ? AssetImage(AppAssets.allAvatars[avatarIndex]) : null,
        child: hasAvatar
            ? null
            : const Icon(
                Icons.person_rounded,
                color: AppColors.muted,
                size: 40,
              ),
      ),
    );
  }

  Future<void> logout() async {
    await getIt<LogoutUsecase>()();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(AppRoutes.login(), (_) => false);
  }

  Widget buildStatItem(String number, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.field,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            number,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 26,
              fontWeight: FontWeight.w600,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 6),
          // FittedBox shrinks the label on small phones instead of overflowing.
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 14, color: AppColors.primary),
                const SizedBox(width: 4),
                Text(
                  label,
                  style: const TextStyle(color: AppColors.muted, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Filled blush for the main action; [isOutlined] for the secondary one.
  Widget buildButton({
    required String text,
    required VoidCallback onPressed,
    IconData? icon,
    bool isOutlined = false,
  }) {
    final foreground = isOutlined ? AppColors.error : AppColors.onPrimary;
    return SizedBox(
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor:
              isOutlined ? AppColors.transparent : AppColors.primary,
          foregroundColor: foreground,
          overlayColor: foreground,
          shadowColor: AppColors.transparent,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: isOutlined
                ? const BorderSide(color: AppColors.stroke, width: 1.5)
                : BorderSide.none,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 18),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- Tabs ----------------

  TabBar buildTabBar() {
    return TabBar(
      onTap: (index) {
        setState(() {
          selectedTab = index;
        });
      },
      indicatorColor: AppColors.primary,
      indicatorWeight: 2.5,
      indicatorSize: TabBarIndicatorSize.tab,
      dividerColor: AppColors.stroke,
      labelColor: AppColors.primary,
      unselectedLabelColor: AppColors.muted,
      labelStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      unselectedLabelStyle: const TextStyle(fontSize: 15),
      tabs: [
        Tab(
          height: 64,
          icon: const Icon(Icons.bookmarks_rounded, size: 22),
          text: AppLocalizations.of(context)!.wishList,
        ),
        Tab(
          height: 64,
          icon: const Icon(Icons.history_rounded, size: 22),
          text: AppLocalizations.of(context)!.history,
        ),
      ],
    );
  }

  Widget buildMoviesGrid(List<MovieEntity> movies) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
      sliver: SliverGrid.builder(
        itemCount: movies.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.68,
        ),
        itemBuilder: (context, index) => MovieCard(
          movie: movies[index],
          onTap: () async {
            await Navigator.push(
                context, AppRoutes.movieDetails(movies[index].id));
            listsCubit.getWishlistAndHistory();
          },
        ),
      ),
    );
  }

  Widget buildEmptyWatchList() {
    // SliverFillRemaining = take the rest of the screen under the tabs
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
        child: Center(
            child:
                Image.asset('assets/profile_images/Empty 1.png', width: 124)),
      ),
    );
  }
}
