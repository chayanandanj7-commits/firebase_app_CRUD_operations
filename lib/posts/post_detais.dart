import 'package:firebase_app/utils/utils.dart';
import 'package:firebase_app/widgets/roundbutton.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class PostDetais extends StatefulWidget {
  final String title;

  const PostDetais({super.key, required this.title});

  @override
  State<PostDetais> createState() => _PostDetaisState();
}

class _PostDetaisState extends State<PostDetais> {
  String? desc;
  TextEditingController editedController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    final dataRef = FirebaseDatabase.instance.ref('posts/${widget.title}');

    dataRef.onValue.listen((event) {
      final data = event.snapshot;
      print(data.child('Desc').value);
      desc = data.child('Desc').value.toString();
      setState(() {});
    });
  }

  void deletePost() {
    final dataRef = FirebaseDatabase.instance.ref('posts/${widget.title}');

    dataRef
        .remove()
        .then((value) {
          Utils().tostmessage("Post deleted", true);

          Navigator.pop(context); // go back after delete
        })
        .onError((error, stackTrace) {
          Utils().tostmessage(error.toString(), false);
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Post Details", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        actions: [
          PopupMenuButton(
            icon: Icon(Icons.more_vert, color: Colors.white),
            borderRadius: BorderRadius.circular(40),
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 1,
                child: ListTile(
                  onTap: () {
                    Navigator.pop(context);
                    showdialog(desc, widget.title);
                  },
                  leading: Icon(Icons.edit),
                  title: Text("Edit"),
                ),
              ),
              PopupMenuItem(
                value: 2,
                child: ListTile(
                  onTap: () {
                    deletePost();
                    Navigator.pop(context);
                    setState(() {});
                  },
                  leading: Icon(Icons.delete, color: Colors.red),
                  title: Text("Delete"),
                ),
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30),
            Text("Title  : ${widget.title}", style: TextStyle(fontSize: 30)),
            SizedBox(height: 20),
            Text("Desc  : $desc", style: TextStyle(fontSize: 25)),
          ],
        ),
      ),
    );
  }

  Future<void> showdialog(String? Desc, String title) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        editedController.text = Desc ?? "null";
        return AlertDialog(
          title: Text("Update Description "),
          content: Container(
            child: TextFormField(
              maxLines: 4,
              controller: editedController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: Roundbutton(
                    title: "Cancel",
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Roundbutton(
                    title: "Update  ",
                    onTap: () {
                      final dataRef = FirebaseDatabase.instance.ref(
                        'posts/${widget.title}',
                      );

                      dataRef
                          .update({'Desc': editedController.text.toString()})
                          .then((onValue) {
                            Utils().tostmessage(
                              "Description Updated successfully",
                              true,
                            );
                            setState(() {});
                          })
                          .onError((error, StackTrace) {
                            Utils().tostmessage(error.toString(), false);
                          });

                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
