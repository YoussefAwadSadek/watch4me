import 'package:watch4me/features/movies/domain/entities/movie_entity.dart';
import 'package:watch4me/features/movies/domain/repository/movie_repo.dart';

class GetMoviesUseCase {
  final MovieRepository repository;

  GetMoviesUseCase(this.repository);

  Future<List<MovieEntity>> call({
    String? query,
    String? genre,
    int? page,
    int? limit,
  }) {
    return repository.getMovies(
      query: query,
      genre: genre,
      page: page,
      limit: limit,
    );
  }
}
