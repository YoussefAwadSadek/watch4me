import 'package:get_it/get_it.dart';
import 'package:watch4me/features/movies/ui/screens/genre_movies/cubit/genre_movies_cubit.dart';
import 'package:watch4me/features/movie_details/domain/usecase/add_bookmark_usecase.dart';
import 'package:watch4me/features/movie_details/domain/usecase/is_bookmarked_usecase.dart';
import 'package:watch4me/features/movie_details/domain/usecase/remove_bookmark_usecase.dart';
import 'package:watch4me/features/movie_details/domain/usecase/save_to_history_usecase.dart';
import 'package:watch4me/features/movies/domain/usecase/add_to_history_usecase.dart';
import 'package:watch4me/features/movies/domain/usecase/get_browse_movies_usecase.dart';
import 'package:watch4me/features/auth/data/repository/auth_repo_impl.dart';
import 'package:watch4me/features/auth/data/repository/data_source/auth_remote_data_source.dart';
import 'package:watch4me/features/auth/domain/repository/auth_repo.dart';
import 'package:watch4me/features/auth/domain/usecase/google_login_usecase.dart';
import 'package:watch4me/features/auth/domain/usecase/login_usecase.dart';
import 'package:watch4me/features/auth/domain/usecase/register_usecase.dart';
import 'package:watch4me/features/auth/domain/usecase/reset_password_usecase.dart';
import 'package:watch4me/features/auth/ui/cubit/login_cubit.dart';
import 'package:watch4me/features/auth/ui/cubit/register_cubit.dart';
import 'package:watch4me/features/movie_details/data/repository/data_source/movie_details_remote_data_source.dart';
import 'package:watch4me/features/movie_details/data/repository/data_source/watchlist_remote_data_source.dart';
import 'package:watch4me/features/movie_details/data/repository/movie_details_repo_impl.dart';
import 'package:watch4me/features/movie_details/domain/repository/movie_details_repo.dart';
import 'package:watch4me/features/movie_details/domain/usecase/get_movie_details_usecase.dart';
import 'package:watch4me/features/movie_details/domain/usecase/get_movie_suggestions_usecase.dart';
import 'package:watch4me/features/movie_details/ui/cubit/movie_details_cubit.dart';
import 'package:watch4me/features/movies/data/repository/data_source/movie_remote_data_source.dart';
import 'package:watch4me/features/movies/data/repository/movie_repo_impl.dart';
import 'package:watch4me/features/movies/domain/repository/movie_repo.dart';
import 'package:watch4me/features/movies/domain/usecase/get_movies_usecase.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/home_tab/cubit/home_cubit.dart';
import 'package:watch4me/features/movies/data/repository/data_source/profile_remote_data_source.dart';
import 'package:watch4me/features/movies/data/repository/profile_repo_impl.dart';
import 'package:watch4me/features/movies/domain/repository/profile_repo.dart';
import 'package:watch4me/features/movies/domain/usecase/delete_account_usecase.dart';
import 'package:watch4me/features/movies/domain/usecase/history_usecase.dart';
import 'package:watch4me/features/movies/domain/usecase/logout_usecase.dart';
import 'package:watch4me/features/movies/domain/usecase/update_profile_usecase.dart';
import 'package:watch4me/features/movies/domain/usecase/wishlist_usecase.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/profile_tab/cubit/profile_cubit.dart';

import 'package:watch4me/features/movies/domain/usecase/get_user_data_usecase.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/search_tab/cubit/search_cubit.dart';
import 'package:watch4me/core/network/api_manager.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:watch4me/features/movies/data/repository/data_source/browse_remote_data_source.dart';
import 'package:watch4me/features/movies/data/repository/browse_repo_impl.dart';
import 'package:watch4me/features/movies/domain/repository/browse_repo.dart';
import 'package:watch4me/features/movies/ui/screens/main_tab/tabs/browse_tab/cubit/browse_cubit.dart';
import 'package:watch4me/features/movies/data/repository/data_source/browse_firebase_data_source.dart';

final getIt = GetIt.instance;

void servicesLocator() {
  getIt.registerLazySingleton<ApiManager>(() => ApiManager());
  getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  getIt.registerLazySingleton<FirebaseFirestore>(
      () => FirebaseFirestore.instance);

  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(auth: getIt(), firestore: getIt()),
  );

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt()),
  );

  getIt.registerLazySingleton(() => LoginUseCase(getIt()));

  getIt.registerLazySingleton(() => GoogleLoginUseCase(getIt()));

  getIt.registerLazySingleton(() => RegisterUseCase(getIt()));

  getIt.registerLazySingleton(() => ResetPasswordUseCase(getIt()));

  getIt.registerFactory(
    () => LoginCubit(
      loginUseCase: getIt(),
      googleLoginUseCase: getIt(),
      resetPasswordUseCase: getIt(),
    ),
  );

  getIt.registerFactory(() => RegisterCubit(getIt()));

  getIt.registerLazySingleton<MovieRemoteDataSource>(
    () => MovieRemoteDataSource(getIt()),
  );

  getIt.registerLazySingleton<MovieRepository>(
    () => MovieRepositoryImpl(getIt()),
  );

  getIt.registerLazySingleton<GetMoviesUseCase>(
    () => GetMoviesUseCase(getIt()),
  );

  getIt.registerFactory<GenreMoviesCubit>(
    () => GenreMoviesCubit(getIt()),
  );

  getIt.registerFactory<HomeCubit>(
    () => HomeCubit(getIt()),
  );

  getIt.registerFactory<SearchCubit>(
    () => SearchCubit(getIt()),
  );

  getIt.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(firestore: getIt(), auth: getIt()),
  );

  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepoImplementation(getIt()),
  );

  getIt.registerLazySingleton<GetUserDataUsecase>(
    () => GetUserDataUsecase(getIt()),
  );

  getIt.registerLazySingleton(() => UpdateProfileUsecase(getIt()));

  getIt.registerLazySingleton(() => DeleteAccountUsecase(getIt()));

  getIt.registerLazySingleton(() => LogoutUsecase(getIt()));

  getIt.registerLazySingleton(() => GetWishlistUsecase(getIt()));

  getIt.registerLazySingleton(() => GetHistoryUsecase(getIt()));

  getIt.registerFactory(
    () => ProfileCubit(
      updateProfileUsecase: getIt(),
      deleteAccountUseCase: getIt(),
      getUserDataUsecase: getIt(),
      logoutUsecase: getIt(),
      getWishlistUsecase: getIt(),
      getHistoryUseCase: getIt(),
    ),
  );

  // Data Sources
  getIt.registerLazySingleton<BrowseRemoteDataSource>(
    () => BrowseRemoteDataSourceImpl(getIt<ApiManager>()),
  );
  getIt.registerLazySingleton<BrowseFirebaseDataSource>(
    () => BrowseFirebaseDataSourceImpl(
      firestore: FirebaseFirestore.instance,
      auth: FirebaseAuth.instance,
    ),
  );

// Repository
  getIt.registerLazySingleton<BrowseRepository>(
    () => BrowseRepositoryImpl(
      remoteDataSource: getIt<BrowseRemoteDataSource>(),
      firebaseDataSource: getIt<BrowseFirebaseDataSource>(),
    ),
  );

// Cubit
  getIt.registerLazySingleton(() => GetBrowseMoviesUseCase(getIt()));

  getIt.registerLazySingleton(() => AddToHistoryUseCase(getIt()));

  getIt.registerFactory<BrowseCubit>(
    () => BrowseCubit(
      getBrowseMoviesUseCase: getIt(),
      addToHistoryUseCase: getIt(),
    ),
  );

  getIt.registerLazySingleton<MovieDetailsRemoteDataSource>(
    () => MovieDetailsRemoteDataSource(getIt()),
  );

  getIt.registerLazySingleton<MovieDetailsRepository>(
    () => MovieDetailsRepositoryImpl(getIt(), getIt()),
  );

  getIt.registerLazySingleton(() => GetMovieDetailsUseCase(getIt()));

  getIt.registerLazySingleton(() => GetMovieSuggestionsUseCase(getIt()));

  getIt.registerLazySingleton(() => IsBookmarkedUseCase(getIt()));

  getIt.registerLazySingleton(() => AddBookmarkUseCase(getIt()));

  getIt.registerLazySingleton(() => RemoveBookmarkUseCase(getIt()));

  getIt.registerLazySingleton(() => SaveToHistoryUseCase(getIt()));

  getIt.registerFactory<MovieDetailsCubit>(
    () => MovieDetailsCubit(
      getMovieDetailsUseCase: getIt(),
      getMovieSuggestionsUseCase: getIt(),
      saveToHistoryUseCase: getIt(),
    ),
  );

  getIt.registerLazySingleton<WatchlistRemoteDataSource>(
    () => WatchlistRemoteDataSource(firestore: getIt(), auth: getIt()),
  );
}
