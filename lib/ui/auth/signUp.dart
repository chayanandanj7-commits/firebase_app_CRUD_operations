import 'package:firebase_app/ui/auth/Login_screen.dart';
import 'package:firebase_app/utils/utils.dart';
import 'package:firebase_app/widgets/roundbutton.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool loading = false;
  TextEditingController emaialcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign Up "),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Form(
        key: _formkey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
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
                  title: "Sign up",
                  onTap: () async {
                    if (_formkey.currentState!.validate()) {
                      setState(() {
                        loading = true;
                      });

                      await _auth
                          .createUserWithEmailAndPassword(
                            email: emaialcontroller.text.toString(),
                            password: passwordcontroller.text.toString(),
                          )
                          .then((onValue) {
                            Utils().tostmessage(
                              "Account created successfully",
                              true,
                            );
                            setState(() {
                              loading = false;
                            });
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
                Text("Already have an account"),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  child: Text("Login"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
