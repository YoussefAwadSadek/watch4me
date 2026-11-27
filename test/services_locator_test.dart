import 'package:flutter_test/flutter_test.dart';
import 'package:watch4me/core/services/services_locator.dart';
import 'package:watch4me/features/movie_details/ui/cubit/movie_details_cubit.dart';

void main() {
  setUpAll(servicesLocator);

  test('MovieDetailsCubit is registered in getIt', () {
    expect(getIt.isRegistered<MovieDetailsCubit>(), isTrue);
  });
}
