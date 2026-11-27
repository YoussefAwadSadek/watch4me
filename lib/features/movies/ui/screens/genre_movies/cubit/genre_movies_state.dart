import 'package:equatable/equatable.dart';
import 'package:watch4me/features/movies/domain/entities/movie_entity.dart';

abstract class GenreMoviesState extends Equatable {
  const GenreMoviesState();

  @override
  List<Object?> get props => [];
}

class GenreMoviesLoading extends GenreMoviesState {
  const GenreMoviesLoading();
}

class GenreMoviesError extends GenreMoviesState {
  final String message;

  const GenreMoviesError(this.message);

  @override
  List<Object?> get props => [message];
}

class GenreMoviesLoaded extends GenreMoviesState {
  final List<MovieEntity> movies;

  /// False once the API returns a short page: there is nothing left to load.
  final bool hasMore;

  /// True while the next page is being fetched (shows a footer spinner).
  final bool isLoadingMore;

  const GenreMoviesLoaded({
    required this.movies,
    required this.hasMore,
    this.isLoadingMore = false,
  });

  GenreMoviesLoaded copyWith({bool? isLoadingMore}) => GenreMoviesLoaded(
        movies: movies,
        hasMore: hasMore,
        isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      );

  @override
  List<Object?> get props => [movies, hasMore, isLoadingMore];
}
