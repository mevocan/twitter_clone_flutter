import 'package:twitter_clone/features.auth/domain/entities/user_entity.dart';
import 'package:twitter_clone/features.auth/domain/repositories/auth_repository.dart';

class MockAuthRepository implements AuthRepository{
  @override
  Future<String> register({required UserEntity user}) async {
    return 'token';
  }
}

class MockAuthRepositoryError implements AuthRepository {
  @override
  Future<String> register({required UserEntity user}) async {
    throw Exception('Error registering user');
  }
}