import 'package:e_commerce/features/user/domain/entities/user_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final String? name;
  final String? email;
  final String? role;

  UserModel({this.name, this.email, this.role});

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}

extension UserModelMapper on UserModel {
  UserEntity toEntity() {
    return UserEntity(name: name ?? '', email: email ?? '', role: role ?? '');
  }
}
