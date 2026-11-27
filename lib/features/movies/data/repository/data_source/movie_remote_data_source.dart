import 'dart:convert';
import 'package:watch4me/core/network/api_constants.dart';
import 'package:watch4me/core/network/api_manager.dart';
import 'package:watch4me/features/movies/data/models/movie_model.dart';

class MovieRemoteDataSource {
  final ApiManager apiManager;

  MovieRemoteDataSource(this.apiManager);

  Future<List<MovieModel>> getMovies({
    String? query,
    String? genre,
    int? page,
    int? limit,
  }) async {
    final response = await apiManager.getRequest(
      ApiConstants.listMovies,
      queryParameters: {
        if (query != null && query.isNotEmpty) 'query_term': query,
        if (genre != null && genre.isNotEmpty) 'genre': genre,
        if (page != null) 'page': '$page',
        if (limit != null) 'limit': '$limit',
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List<dynamic> movies = data['data']['movies'] ?? [];

      return movies.map((movie) => MovieModel.fromJson(movie)).toList();
    } else {
      throw Exception('Failed to load movies');
    }
  }
}
