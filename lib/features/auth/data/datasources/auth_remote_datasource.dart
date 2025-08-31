//The purpose of this class is to enusure that if we change any remote data source
//we can exactly follow the contract .
//so we make an interface that declare only those functions that are called by
//our remote data source supabase will use. And a class that implements
//those functions . Since these function are specific to supabase we
//therefore keep it in a separate interface in a separate folder.
import 'package:flutter_application_blog_app/core/theme/error/exception.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class AuthRemoteDataSource {
  //now create two method in it.
  Future<String> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  });
  Future<String> loginWithEmailPassword({
    required String email,
    required String password,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient supabaseClient;
  //we can also initialize supabase client as 'final SupabaseClient supabaseClient=supbabase etc
  //but in this way we will actually create a dependency between
  //AuthRemoteDataSourceIMPl and supabaseClient and in future if we want
  //to change remote database from supabase to e.g firebase we have to
  //change a lot. So to resolve this we have taken it as input through
  //the constructor from outside this class so that we can inject any
  //client.
  AuthRemoteDataSourceImpl(this.supabaseClient);
  @override
  Future<String> signUpWithEmailPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    //Here we write the code to create a user in the builten database
    //of Authentication in supabase.
    //In the Authentication database it already has user table.
    //so we need to create our user in this table.

    try {
      //auth.signUp allows only take password and email as an argument
      //but if you also want to pass other data use the "data" parameter
      //of signUp function and pass named argument as a key /value pair.
      final response = await supabaseClient.auth.signUp(
        password: password,
        email: email,
        data: {'name': name},
      );
      if (response.user == null) {
        throw const ServerException(
            'User is null'); //ServerException is our custom class.
      }
      return response.user!.id; // if user is not null than give it id
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

//To do implement loginWithEmailPasswordFunction
  @override
  Future<String> loginWithEmailPassword({
    required String email,
    required String password,
    //required String name,
  }) async {
    //Here we write the code to create a user in the builten database
    //of Authentication in supabase.
    //In the Authentication database it already has user table.
    //so we need to create our user in this table.

    try {
      //auth.signUp allows only take password and email as an argument
      //but if you also want to pass other data use the "data" parameter
      //of signUp function and pass named argument as a key /value pair.
      final response = await supabaseClient.auth.signUp(
        password: password,
        email: email,
        //data: {'name': name},
      );
      if (response.user == null) {
        throw const ServerException(
            'User is null'); //ServerException is our custom class.
      }
      return response.user!.id; // if user is not null than give it id
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
