import 'package:flutter/material.dart';
import 'package:flutter_application_blog_app/core/theme/app_pallete.dart';

class AuthCheckbox extends StatelessWidget {
  final bool value;
   

  const AuthCheckbox({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: value,
      activeColor: AppPallete.gradient2,
      onChanged: (value) {
        
      },
      title: const Text("I agree to the terms and conditions"),
      controlAffinity: ListTileControlAffinity.leading, // checkbox on left
    );
  }
}
