import 'package:firebase_app/utils/utils.dart';
import 'package:firebase_app/widgets/roundbutton.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class AddPost extends StatefulWidget {
  const AddPost({super.key});

  @override
  State<AddPost> createState() => _AddPostState();
}

class _AddPostState extends State<AddPost> {
  get auth => null;
  final dataref = FirebaseDatabase.instance.ref('posts');
  TextEditingController titlecontrol = TextEditingController();
  TextEditingController desccontrol = TextEditingController();

  final _formkey = GlobalKey<FormState>();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Post", style: TextStyle(color: Colors.white)),
        centerTitle: true,

        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formkey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    controller: titlecontrol,
                    maxLines: 1,

                    validator: (value) {
                      if (value!.isEmpty) {
                        return "please Enter the Title ";
                      }
                      return null;
                    },

                    decoration: InputDecoration(
                      hintText: ' Enter the Title',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    controller: desccontrol,
                    maxLines: 4,

                    validator: (value) {
                      if (value!.isEmpty) {
                        return "please Enter Description ";
                      }
                      return null;
                    },

                    decoration: InputDecoration(
                      hintText: 'Enter the Description about it ',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Roundbutton(
                  loading: loading,
                  title: "Add",
                  onTap: () {
                    if (_formkey.currentState!.validate()) {
                      setState(() {
                        loading = true;
                      });
                      dataref
                          .child(titlecontrol.text.toString())
                          .set({
                            'title': titlecontrol.text.toString(),
                            'Desc': desccontrol.text.toString(),
                          })
                          .then((onValue) {
                            Utils().tostmessage("Post added success", true);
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

                      Navigator.pop(context);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
