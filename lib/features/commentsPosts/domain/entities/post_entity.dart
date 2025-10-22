import 'package:equatable/equatable.dart';

import 'comment_entity.dart';

class PostEntity extends Equatable {
  final int id;
  final String title;
  final String body;
  final String username;
  final List<CommentEntity> listOfComments;
  final DateTime createdAt;

  const PostEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.username,
    required this.listOfComments,
    required this.createdAt,
  });

  @override
  List<Object?> get props =>
      [id, title, body, username, listOfComments, createdAt];
}
