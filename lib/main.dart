import 'package:flutter/material.dart';
import 'package:flutter_application_blog_app/core/theme/secrets/app_secrets.dart';
// import 'package:flutter_application_blog_app/features/auth/presentation/pages/login_page.dart';

import 'package:flutter_application_blog_app/core/theme/theme.dart';
import 'package:flutter_application_blog_app/features/invoice/presentation/pages/invoice_person.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

//import 'package:flutter_application_minal/features/auth/presentation/pages/signup_page.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); //as a precuatuanary measure
  await Supabase.initialize(
      url: AppSecrets.superbaseUrl, anonKey: AppSecrets.superbaseApiKey);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //to remove upper banner set debugshow
      debugShowCheckedModeBanner: false,
      title: 'Blog App',
      //to set the dark theme of all the app we will use theme property
      //we define our own class called AppTheme in theme directory and define
      //a static variable darkthememode
      theme: AppTheme.darkThemeMode,
      home: const InvoicePerson(),
    );
  }
}
