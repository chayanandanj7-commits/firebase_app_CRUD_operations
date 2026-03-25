import 'dart:async';

import 'package:firebase_app/ui/auth/Login_screen.dart';
import 'package:flutter/material.dart';

class Splashtime {
  void splash(BuildContext context) {
    Timer(
      Duration(seconds: 4),
      () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      ),
    );
  }
}
