import 'package:flutter_application_blog_app/core/theme/error/failures.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class UseCase<SuccessType,Params>{
  //every usecase has only one function because usecase are suppose
  //to do one task
  //because every usecase can return different type of object hence we It will take a
  //SuccessType as input.
  //call function is a unique function. This will take diffrent
  //set of parameters for login and sign up hence UseCase class
  //takes Params as input which will be the object of Paramters.

  Future<Either<Failure,SuccessType>>call(Params params);

}