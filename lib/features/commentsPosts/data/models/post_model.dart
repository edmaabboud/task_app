import '../../domain/entities/post_entity.dart';
import 'comment_model.dart';

class PostModel extends PostEntity {
  const PostModel({
    required super.id,
    required super.title,
    required super.body,
    required super.username,
    required super.listOfComments,
    required super.createdAt,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    final comments = (json['listOfComments'] as List<dynamic>)
        .map((c) => CommentModel.fromJson(c))
        .toList();

    return PostModel(
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
      username: json['username'] as String,
      listOfComments: comments,
      createdAt: DateTime.parse(json['created_at']),
    );
  }
  Map<String, dynamic> toJson() => {
        'title': title,
        'body': body,
        'username': username,
      };
}
