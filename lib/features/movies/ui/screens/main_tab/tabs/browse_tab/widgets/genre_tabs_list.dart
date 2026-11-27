import 'package:flutter/material.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/browse_tab/widgets/genre_tab_item.dart';

class GenreTabsList extends StatelessWidget {
  final List<String> genres;
  final String selectedGenre;
  final ValueChanged<String> onGenreSelected;

  const GenreTabsList({
    super.key,
    required this.genres,
    required this.selectedGenre,
    required this.onGenreSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: genres.length,
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final genre = genres[index];
          final isSelected = genre == selectedGenre;

          return GenreTabItem(
            genre: genre,
            isSelected: isSelected,
            onTap: () => onGenreSelected(genre),
          );
        },
      ),
    );
  }
}
