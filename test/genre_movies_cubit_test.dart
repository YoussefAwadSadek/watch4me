import 'package:flutter_test/flutter_test.dart';
import 'package:watch4me/features/movies/domain/entities/movie_entity.dart';
import 'package:watch4me/features/movies/domain/repository/movie_repo.dart';
import 'package:watch4me/features/movies/domain/usecase/get_movies_usecase.dart';
import 'package:watch4me/features/movies/ui/screens/genre_movies/cubit/genre_movies_cubit.dart';
import 'package:watch4me/features/movies/ui/screens/genre_movies/cubit/genre_movies_state.dart';

MovieEntity movie(int id) => MovieEntity(
      id: id,
      title: 'Movie $id',
      titleEnglish: 'Movie $id',
      titleLong: 'Movie $id',
      year: 2026,
      rating: 7,
      runtime: 100,
      genres: const ['Action'],
      summary: '',
      descriptionFull: '',
      backgroundImage: '',
      backgroundImageOriginal: '',
      smallCoverImage: '',
      mediumCoverImage: '',
      largeCoverImage: '',
    );

/// Serves [total] movies for one genre, [limit] per page, and records calls.
class FakeMovieRepository implements MovieRepository {
  FakeMovieRepository(this.total, {this.overlapOnPage2 = false});

  final int total;
  final bool overlapOnPage2;
  final calls = <String>[];

  @override
  Future<List<MovieEntity>> getMovies({
    String? query,
    String? genre,
    int? page,
    int? limit,
  }) async {
    calls.add('$genre p$page l$limit');
    final size = limit!;
    var start = (page! - 1) * size;
    // Simulate a new movie being added between requests: page 2 repeats
    // the last item of page 1.
    if (overlapOnPage2 && page == 2) start -= 1;
    final end = (start + size).clamp(0, total);
    return [for (var i = start; i < end; i++) movie(i)];
  }
}

void main() {
  const size = GenreMoviesCubit.pageSize;

  test('loads the first page of the genre', () async {
    final repo = FakeMovieRepository(size * 3);
    final cubit = GenreMoviesCubit(GetMoviesUseCase(repo));

    await cubit.load('action');

    final state = cubit.state as GenreMoviesLoaded;
    expect(state.movies, hasLength(size));
    expect(state.hasMore, isTrue);
    expect(repo.calls, ['action p1 l$size']);
  });

  test('loadMore appends the next page and stops at a short page', () async {
    final repo = FakeMovieRepository(size + 5);
    final cubit = GenreMoviesCubit(GetMoviesUseCase(repo));

    await cubit.load('action');
    await cubit.loadMore();

    final state = cubit.state as GenreMoviesLoaded;
    expect(state.movies, hasLength(size + 5));
    expect(state.hasMore, isFalse);

    await cubit.loadMore(); // nothing left: no further request
    expect(repo.calls, ['action p1 l$size', 'action p2 l$size']);
  });

  test('a movie repeated across pages is shown once', () async {
    final repo = FakeMovieRepository(size * 3, overlapOnPage2: true);
    final cubit = GenreMoviesCubit(GetMoviesUseCase(repo));

    await cubit.load('action');
    await cubit.loadMore();

    final ids = (cubit.state as GenreMoviesLoaded).movies.map((m) => m.id);
    expect(ids.toSet(), hasLength(ids.length));
  });
}
