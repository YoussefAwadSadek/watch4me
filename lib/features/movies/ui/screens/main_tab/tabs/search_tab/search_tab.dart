import 'dart:async';
import 'package:watch4me/core/localization/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/core/utils/app_assets.dart';
import 'package:watch4me/features/movies/data/models/movie_model.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/home_tab/widgets/movie_card.dart';

import 'package:watch4me/core/services/services_locator.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/search_tab/cubit/search_cubit.dart';

class SearchTab extends StatefulWidget {
  final List<MovieModel> movies;
  final ValueChanged<String>? onSearchChanged;

  const SearchTab({
    super.key,
    this.movies = const [],
    this.onSearchChanged,
  });

  @override
  State<SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<SearchTab> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SearchCubit>(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 12.0,
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: _searchController,
                      onChanged: (query) {
                        if (_debounce?.isActive ?? false) {
                          _debounce!.cancel();
                        }

                        _debounce = Timer(
                          const Duration(milliseconds: 500),
                          () {
                            context.read<SearchCubit>().searchMovies(query);
                          },
                        );
                      },
                      style: const TextStyle(
                        color: AppColors.white,
                      ),
                      decoration: InputDecoration(
                        hintText: AppLocalizations.of(context)!.search,
                        hintStyle: const TextStyle(
                          color: AppColors.white,
                          fontSize: 16,
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: AppColors.white,
                          size: 24,
                        ),
                        filled: true,
                        fillColor: AppColors.surfaceColor,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 16,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    Expanded(
                      child: BlocBuilder<SearchCubit, SearchState>(
                        builder: (context, state) {
                          if (state is SearchLoading) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }

                          if (state is SearchSuccess) {
                            return GridView.builder(
                              padding: const EdgeInsets.only(top: 16),
                              itemCount: state.movies.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                                childAspectRatio: 0.7,
                              ),
                              itemBuilder: (context, index) {
                                final movie = state.movies[index] as MovieModel;

                                return MovieCard(
                                  movie: movie,
                                );
                              },
                            );
                          }

                          return Center(
                            child: Image.asset(
                              AppAssets.popcorn,
                              width: 160,
                              height: 160,
                              fit: BoxFit.contain,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
