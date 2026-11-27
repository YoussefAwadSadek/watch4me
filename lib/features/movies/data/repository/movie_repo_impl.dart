import 'package:watch4me/features/movies/data/repository/data_source/movie_remote_data_source.dart';
import 'package:watch4me/features/movies/domain/entities/movie_entity.dart';
import 'package:watch4me/features/movies/domain/repository/movie_repo.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remoteDataSource;

  MovieRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<MovieEntity>> getMovies({
    String? query,
    String? genre,
    int? page,
    int? limit,
  }) {
    return remoteDataSource.getMovies(
      query: query,
      genre: genre,
      page: page,
      limit: limit,
    );
  }
}
