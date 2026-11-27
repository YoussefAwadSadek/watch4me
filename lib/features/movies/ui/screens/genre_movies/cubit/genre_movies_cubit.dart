import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch4me/features/movies/domain/usecase/get_movies_usecase.dart';
import 'package:watch4me/features/movies/ui/screens/genre_movies/cubit/genre_movies_state.dart';

/// Loads every movie of one genre, a page at a time ("See more" on Home).
class GenreMoviesCubit extends Cubit<GenreMoviesState> {
  final GetMoviesUseCase getMoviesUseCase;

  GenreMoviesCubit(this.getMoviesUseCase) : super(const GenreMoviesLoading());

  static const int pageSize = 30;

  String _genre = '';
  int _page = 0;
  bool _fetching = false;

  Future<void> load(String genre) async {
    _genre = genre;
    _page = 0;
    emit(const GenreMoviesLoading());
    try {
      final movies = await getMoviesUseCase(
        genre: genre,
        page: 1,
        limit: pageSize,
      );
      _page = 1;
      emit(GenreMoviesLoaded(
        movies: movies,
        hasMore: movies.length == pageSize,
      ));
    } catch (e) {
      emit(GenreMoviesError(e.toString()));
    }
  }

  Future<void> loadMore() async {
    final current = state;
    if (current is! GenreMoviesLoaded || !current.hasMore || _fetching) return;
    _fetching = true;
    emit(current.copyWith(isLoadingMore: true));
    try {
      final next = await getMoviesUseCase(
        genre: _genre,
        page: _page + 1,
        limit: pageSize,
      );
      _page++;
      // Pages can overlap when new movies are added between requests.
      final seen = current.movies.map((m) => m.id).toSet();
      final fresh = next.where((m) => seen.add(m.id)).toList();
      emit(GenreMoviesLoaded(
        movies: [...current.movies, ...fresh],
        hasMore: next.length == pageSize,
      ));
    } catch (_) {
      // Keep what is already on screen; scrolling again retries.
      emit(current.copyWith(isLoadingMore: false));
    } finally {
      _fetching = false;
    }
  }
}
