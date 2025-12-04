import 'package:flutter/material.dart';
import 'package:todo_app/models/post_model.dart';
import 'package:todo_app/services/post_service.dart';

class PostDetailsPage extends StatefulWidget {
  final PostModel? post;
  const PostDetailsPage({super.key, this.post});

  @override
  State<PostDetailsPage> createState() => _PostDetailsPageState();
}

class _PostDetailsPageState extends State<PostDetailsPage> {
  PostService _postService = PostService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        title: Text("Post Details", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.brown,
      ),
      backgroundColor: Colors.brown,
      body: Container(
        padding: EdgeInsets.all(20),
        height: double.infinity,
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${widget.post!.title}",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
            SizedBox(height: 20),
            Divider(height: 1, color: Colors.white30),
            SizedBox(height: 20),

            Text(
              "${widget.post!.body}",
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
            Divider(height: 1, color: Colors.white30),
            SizedBox(height: 20),

            Text(
              "comments",
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
            Expanded(
              child: FutureBuilder(
                future: _postService.getComments(widget.post!.id),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return ListView.builder(
                      shrinkWrap: true,
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        final comment = snapshot.data![index];
                        return Card(
                          child: ListTile(
                            title: Text(
                              "${comment.name}",
                              style: TextStyle(color: Colors.deepOrange),
                            ),
                            subtitle: Text("${comment.body}"),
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
    );
  }
}
