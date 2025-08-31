import 'package:flutter_application_blog_app/core/theme/error/failures.dart';
import 'package:fpdart/fpdart.dart';

//since error messages and business logic remains independent of data we have made
//abstract interface class where we declare all the functions of business logic
//we install fpdart package. It will give a variable called Either
//Either any oeration can be failed or pass. We have to return different type of objects
//incase of Faailure or success. So we have made a separate class called Failure.
//Either will return Failure and a String object for the time being.
// and declare a function here with parameters. 
//since we need to get data from cloud superbase which is async.Hence 
//we need this fuction to be of type Future.
abstract interface class AuthRepository {
  Future <Either<Failure, String>> signUpWithEmailPassword({required String name,required String email,required String password});
  Future <Either<Failure, String>> loginWithEmailPassword(
    {
      required String email,
      required String password,
    });
  
}
