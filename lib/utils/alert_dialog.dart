import 'package:flutter/material.dart';

import '../common/constants/text_styles.dart';



void showSnackBarMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    backgroundColor: Theme.of(context).colorScheme.primary,
    content: Text(
      message,
      style: TextStyles.heading16()
    ),
    behavior: SnackBarBehavior.floating,
  ));
}
