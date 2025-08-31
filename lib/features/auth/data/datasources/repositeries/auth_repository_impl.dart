
import 'package:flutter_application_blog_app/core/theme/error/exception.dart';
import 'package:flutter_application_blog_app/core/theme/error/failures.dart';
import 'package:flutter_application_blog_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_application_blog_app/features/auth/domain/repositeries/auth_repositeries.dart';
import 'package:fpdart/fpdart.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  const AuthRepositoryImpl(this.remoteDataSource);
  //we want to depend only on the Interface so
  //create the constructor of AuthRemoteDataSource interface and not its implementing class
  //i.e we don't want to care how method is implemented
  //we only want to care what method is present in the contract.
  @override
  Future<Either<Failure, String>> signUpWithEmailPassword(
      {required String name,
      required String email,
      required String password}) async {
    try {
      final userId = await remoteDataSource.signUpWithEmailPassword(
          name: name, email: email, password: password);
      return right(userId); //right is in fpdart package . if success
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> loginWithEmailPassword({
    required String email,
    required String password,
  }) {
    throw UnimplementedError();
  }
}
