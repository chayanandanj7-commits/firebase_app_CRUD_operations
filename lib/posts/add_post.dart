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
  TextEditingController postcontrol = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Post"),
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: postcontrol,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'What is in your  mind?',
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
                setState(() {
                  loading = true;
                });
                dataref
                    .child(DateTime.now().millisecondsSinceEpoch.toString())
                    .set({'title': postcontrol.text.toString()})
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
              },
            ),
          ],
        ),
      ),
    );
  }
}
