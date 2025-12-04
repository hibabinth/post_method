class CommentModel {
  String? name;
  String? email;
  String? body;
  int? postId;
  int? id;

  CommentModel({this.name, this.email, this.body, this.postId, this.id});
  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      postId: json['postId'],
      id: json['id'],
      name: json['name'],
      email: json['email'],
      body: json['body'],
    );
  }
}
