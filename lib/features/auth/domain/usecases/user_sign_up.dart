import 'package:flutter_application_blog_app/core/theme/error/failures.dart';
import 'package:flutter_application_blog_app/core/theme/usecase/usecase.dart';
import 'package:flutter_application_blog_app/features/auth/domain/repositeries/auth_repositeries.dart';
import 'package:fpdart/fpdart.dart';

class UserSignUp implements UseCase<String, UserSignUpParams> {
  final AuthRepository authRepository;
  const UserSignUp(this.authRepository);
  @override
  Future<Either<Failure, String>> call(UserSignUpParams params) async {
    return await authRepository.signUpWithEmailPassword(
        name: params.name, email: params.email, password: params.password);
  }
}

class UserSignUpParams {
  final String name;
  final String email;
  final String password;

  UserSignUpParams(
      {required this.name, required this.email, required this.password});
}
