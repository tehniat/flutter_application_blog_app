import 'package:flutter/material.dart';
import 'package:flutter_application_blog_app/core/theme/app_pallete.dart';

class AppTheme {
  //i want to use the same outlineInputBorder while writing so we stored it in variable
  //and set focusborder. Now i want to change border color during writing at run time
  //so i made it as a function and pass color as a parameter.the default value of which is AppPallete.borderColor
  static _border([Color color = AppPallete.borderColor]) => OutlineInputBorder(
        borderSide: BorderSide(
          color: color,
          width: 3,
        ),
        borderRadius: BorderRadius.circular(10),
      );
  static final darkThemeMode = ThemeData.dark().copyWith(
    appBarTheme: const AppBarTheme(backgroundColor: AppPallete.backgroundColor,),
    
    scaffoldBackgroundColor: AppPallete.backgroundColor,
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.all(27),
      enabledBorder: _border(),
      focusedBorder: _border(AppPallete.gradient2),
    ),
    
  );
}
