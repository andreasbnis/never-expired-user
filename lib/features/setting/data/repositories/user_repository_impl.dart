import '../../../../core/errors/exception.dart';
import '../../../../core/networks/network_info.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_remote_datasource.dart';
import '../models/user_model.dart';

class UserRepositoryImpl implements UserRepository {
  final NetworkInfo networkInfo;
  final UserRemoteDataSource userRemoteDataSource;

  const UserRepositoryImpl({
    required this.networkInfo,
    required this.userRemoteDataSource,
  });

  @override
  Future<UserModel> getProfile() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await userRemoteDataSource.getProfile();

        return result;
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }
}
