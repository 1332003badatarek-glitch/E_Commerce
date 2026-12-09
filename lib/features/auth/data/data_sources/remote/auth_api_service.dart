import 'package:dio/dio.dart';
import 'package:e_commerce/core/network/api_constants.dart';
import 'package:e_commerce/features/auth/data/models/auth_response_model.dart';
import 'package:e_commerce/features/auth/data/models/sign_in_request_body.dart';
import 'package:e_commerce/features/auth/data/models/sign_up_request_body.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_api_service.g.dart';

@RestApi()
abstract class AuthApiService {
  factory AuthApiService(Dio dio, {String? baseUrl}) = _AuthApiService;

  @POST(ApiConstants.signup)
  Future<AuthResponseModel> signUp(@Body() SignUpRequestBody signUpRequestBody);

  @POST(ApiConstants.signin)
  Future<AuthResponseModel> signIn(@Body() SignInRequestBody signInRequestBody);
}
