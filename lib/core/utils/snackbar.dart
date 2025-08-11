import 'package:flutter/material.dart';

void snackBar(BuildContext context, content) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: content));
}
