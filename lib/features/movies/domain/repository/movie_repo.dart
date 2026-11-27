import 'package:watch4me/features/movies/domain/entities/movie_entity.dart';

abstract class MovieRepository {
  Future<List<MovieEntity>> getMovies({
    String? query,
    String? genre,
    int? page,
    int? limit,
  });
}
