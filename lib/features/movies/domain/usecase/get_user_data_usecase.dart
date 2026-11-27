import 'package:watch4me/features/movies/domain/entities/user_entity.dart';
import 'package:watch4me/features/movies/domain/repository/profile_repo.dart';

class GetUserDataUsecase {
  final ProfileRepository repository;
  GetUserDataUsecase(this.repository);

  Future<UserEntity> call() async {
    return await repository.getUserData();
  }
}
