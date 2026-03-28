import 'dart:async';

import 'package:firebase_app/posts/posts.dart';
import 'package:firebase_app/ui/auth/Login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Splashtime {
  void isLogin(BuildContext context) {
    final auth = FirebaseAuth.instance;
    final user = auth.currentUser;

    if (user != null) {
      Timer(
        Duration(seconds: 4),
        () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Posts()),
        ),
      );
    } else {
      Timer(Duration(seconds: 4), ()  {
         Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );

      });
    }
  }
}
