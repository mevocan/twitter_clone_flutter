import 'package:twitter_clone/features.auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<String> register({required UserEntity user});
}