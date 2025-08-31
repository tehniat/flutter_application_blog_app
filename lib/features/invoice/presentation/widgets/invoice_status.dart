import 'package:flutter/material.dart';
import 'package:flutter_application_blog_app/core/theme/app_pallete.dart';
import 'package:flutter_application_blog_app/core/theme/theme.dart';
import 'package:flutter_application_blog_app/core/theme/widget_size.dart';

class InvoiceStatusWidget extends StatelessWidget {
  final String cardUpperText;
  final String rightText;
  final String cardLowerText;
  final String cardPrice;
  final String cardStatus;
  const InvoiceStatusWidget({
    super.key,
    required this.cardUpperText,
    required this.cardLowerText,
    required this.cardPrice,
    required this.cardStatus,
    this.rightText = '+abc',
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      selectedColor: AppPallete.gradient2,
      iconColor: AppPallete.iconColor,
      shape: OutlineInputBorder(
        borderSide: BorderSide(
          color: AppPallete.borderColor,
          width: 3,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      leading: IconButton(
        onPressed: () {},
        icon: const Icon(Icons.delete_forever_rounded),
        focusColor: AppPallete.focusColor,
        hoverColor: AppPallete.hoverColor,
        iconSize: WidgetSize.iconSize,
        disabledColor: AppPallete.disabledColor,
      ),
      title: RichText(
        text: TextSpan(
          text: 'Already have an account? ',
          style: Theme.of(context).textTheme.titleMedium,
          children: [
            TextSpan(
              text: rightText,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppPallete.gradient2, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      subtitle: RichText(
        text: TextSpan(
          text: cardLowerText,
          style: Theme.of(context).textTheme.titleMedium,
          children: [
            TextSpan(
              text: 'signIn',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppPallete.gradient2, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      trailing: Column(
        children: [
          RichText(
            text: TextSpan(
              text: cardPrice,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          RichText(
            text: TextSpan(
              text: cardStatus,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppPallete.gradient2, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
