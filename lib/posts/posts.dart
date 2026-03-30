import 'package:firebase_app/posts/add_post.dart';
import 'package:firebase_app/posts/post_detais.dart';
import 'package:firebase_app/ui/auth/Login_screen.dart';
import 'package:firebase_app/utils/utils.dart';
import 'package:firebase_app/widgets/roundbutton.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';

class Posts extends StatefulWidget {
  const Posts({super.key});

  @override
  State<Posts> createState() => _PostsState();
}

class _PostsState extends State<Posts> {
  String desc = '';
  bool loading = false;
  bool isEmpty = false;

  final auth = FirebaseAuth.instance;
  final dataref = FirebaseDatabase.instance.ref('posts');
  TextEditingController search = TextEditingController();
  TextEditingController editedController = TextEditingController();

  void initState() {
    // TODO: implement initState
    super.initState();

    dataref.onValue.listen((event) {
      if (!event.snapshot.exists) {
        isEmpty = true; // ✅ no data
      } else {
        isEmpty = false; // ✅ data exists
      }
    });
    setState(() {});

    loading = true;
    setState(() {});

    final dataRef = FirebaseDatabase.instance.ref('posts');

    dataRef.onValue.listen((event) {
      final data = event.snapshot;

      desc = data.child('title').value.toString();

      loading = false;
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddPost()),
          );
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        title: Text("Posts", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            onPressed: () {
              auth
                  .signOut()
                  .then((value) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  })
                  .onError((error, stackTrace) {
                    Utils().tostmessage(error.toString(), false);
                  });
            },
            icon: Icon(Icons.logout_outlined, color: Colors.white),
          ),
        ],
      ),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : isEmpty
          ? Center(child: Text("No data preasent here please add some posts"))
          : Column(
              children: [
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    controller: search,
                    onChanged: (value) {
                      setState(() {});
                    },
                    decoration: InputDecoration(
                      hintText: " 🔍︎  Search ",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: FirebaseAnimatedList(
                    query: dataref,
                    itemBuilder: (context, snapshot, animation, index) {
                      index = index + 1;
                      final title = snapshot.child('title').value.toString();

                      if (search.text.isEmpty) {
                        return ListTile(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PostDetais(title: title),
                              ),
                            );
                          },
                          leading: Text(index.toString()),
                          title: Text(snapshot.child('title').value.toString()),
                          trailing: PopupMenuButton(
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 1,
                                child: ListTile(
                                  onTap: () {
                                    Navigator.pop(context);
                                    showdialog(
                                      snapshot.child('Desc').value.toString(),
                                      title,
                                    );
                                  },
                                  leading: Icon(Icons.edit),
                                  title: Text("Edit"),
                                ),
                              ),
                              PopupMenuItem(
                                value: 2,
                                child: ListTile(
                                  onTap: () {
                                    dataref.child(title).remove();
                                    Navigator.pop(context);
                                  },
                                  leading: Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  title: Text("Delete"),
                                ),
                              ),
                            ],
                          ),
                        );
                      } else if (title.toString().toLowerCase().contains(
                        search.text.toLowerCase(),
                      )) {
                        return ListTile(
                          leading: Text(index.toString()),
                          title: Text(snapshot.child('title').value.toString()),
                          trailing: PopupMenuButton(
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 1,
                                child: ListTile(
                                  onTap: () {
                                    Navigator.pop(context);
                                    showdialog(
                                      snapshot.child('Desc').value.toString(),
                                      title,
                                    );
                                  },
                                  leading: Icon(Icons.edit),
                                  title: Text("Edit"),
                                ),
                              ),
                              PopupMenuItem(
                                value: 2,
                                child: ListTile(
                                  leading: Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  title: Text("Delete"),
                                ),
                              ),
                            ],
                          ),
                        );
                      } else {
                        return Container();
                      }
                    },
                  ),
                ),
              ],
            ),
    );
  }

  Future<void> showdialog(String Desc, String title) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        editedController.text = Desc;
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
                      dataref
                          .child(title)
                          .update({'Desc': editedController.text.toString()})
                          .then((onValue) {
                            Utils().tostmessage(
                              "Description Updated successfully",
                              true,
                            );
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
