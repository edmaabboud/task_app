import 'package:equatable/equatable.dart';

class CommentEntity extends Equatable {
  final int postId;
  final String body;
  final String username;
  final String email;
  final DateTime createdAt;

  const CommentEntity({
    required this.postId,
    required this.body,
    required this.username,
    required this.email,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [postId, body, username, email, createdAt];
}
