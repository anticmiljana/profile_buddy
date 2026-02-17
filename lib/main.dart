import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/profile_view_model.dart';
import '../views/profile_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ProfileViewModel(),
      child: MaterialApp(home: ProfileScreen(),),)
  );
}