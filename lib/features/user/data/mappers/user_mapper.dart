import '../../domain/entities/user_entity.dart';
import '../models/user_model.dart';

class UserMapper {
  static UserEntity mapModelToEntity(UserModel model) {
    return UserEntity(
      name: model.name ?? '',
      email: model.email ?? '',
      role: model.role ?? 'user',
    );
  }
}
