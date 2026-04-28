import 'package:flutter/material.dart';
import '/ui/style/theme.dart';
import '/ui/home.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.appTheme,
      home: Home(),
    ),
  );
}
