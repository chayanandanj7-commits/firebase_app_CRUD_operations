import 'package:firebase_app/posts/posts.dart';
import 'package:firebase_app/ui/auth/login_with_phone_number.dart';
import 'package:firebase_app/ui/auth/signUp.dart';
import 'package:firebase_app/utils/utils.dart';
import 'package:firebase_app/widgets/roundbutton.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool loading = false;
  TextEditingController emaialcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text("Login "),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Form(
        key: _formkey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextFormField(
                controller: emaialcontroller,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "please Enter your email ";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Enter your email ",
                  prefixIcon: Icon(Icons.alternate_email),
                ),
              ),
            ),

            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: TextFormField(
                controller: passwordcontroller,
                obscureText: true,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "please Enter your Password ";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Enter your password ",
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
            ),
            SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Roundbutton(
                  loading: loading,
                  title: "Login",
                  onTap: () async {
                    if (_formkey.currentState!.validate()) {
                      setState(() {
                        loading = true;
                      });

                      await _auth
                          .signInWithEmailAndPassword(
                            email: emaialcontroller.text.toString(),
                            password: passwordcontroller.text.toString(),
                          )
                          .then((onValue) {
                            Utils().tostmessage("Account Login  success", true);
                            setState(() {
                              loading = false;
                            });

                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Posts()),
                            );
                          })
                          .onError((error, stackTrace) {
                            Utils().tostmessage(error.toString(), false);
                            setState(() {
                              loading = false;
                            });
                          });
                    }
                  },
                ),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have any account ?"),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignupScreen()),
                    );
                  },
                  child: Text("Sign up"),
                ),
              ],
            ),

            SizedBox(height: 20),

            Text("Or"),
            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginWithPhoneNumber(),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.deepPurple,
                  ),
                  child: Center(
                    child: Text(
                      "Login with Phone number",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
