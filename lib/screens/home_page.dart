import 'package:flutter/material.dart';
import 'package:todo_app/screens/post_details.dart';
import 'package:todo_app/services/post_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  PostService _postService = PostService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.brown),
      backgroundColor: Colors.brown,
      body: SafeArea(
        child: Container(
          height: double.infinity,
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("All post", style: TextStyle(fontSize: 18)),
              ),

              Expanded(
                child: FutureBuilder(
                  future: _postService.getAllPosts(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return ListView.builder(
                        itemCount: snapshot.data!.length,
                        itemBuilder: (context, index) {
                          final post = snapshot.data![index]; // ✔ FIXED

                          return Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Card(
                              color: Colors.blueGrey,
                              elevation: 7,
                              child: ListTile(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          PostDetailsPage(post: post),
                                    ),
                                  );
                                },
                                leading: CircleAvatar(
                                  child: Text(
                                    "${index + 1}",
                                    style: TextStyle(color: Colors.black),
                                  ),
                                ),
                                title: Text(
                                  "${post.title}",
                                  style: TextStyle(),
                                ),
                                subtitle: Text(
                                  "${post.body}",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontStyle: FontStyle.italic,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }

                    return Center(child: CircularProgressIndicator());
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
