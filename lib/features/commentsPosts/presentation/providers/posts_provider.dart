import 'package:flutter/material.dart';
import '../../../../core/failures/exeption.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/usecases/get_posts_usecase.dart';


enum PostsState { initial, loading, loaded, error }

class PostsProvider with ChangeNotifier {
  final GetPostsUseCase getPostsUseCase;

  PostsProvider({required this.getPostsUseCase});

  PostsState _state = PostsState.initial;
  PostsState get state => _state;

  List<PostEntity> _posts = [];
  List<PostEntity> get posts => _posts;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> fetchPosts() async {
    _state = PostsState.loading;
    notifyListeners();

    try {
      _posts = await getPostsUseCase();
      _state = PostsState.loaded;
    } on OfflineException {
      _state = PostsState.error;
      _errorMessage = 'No Internet Connection';
    } on ServerWithReturnedMessageException catch (e) {
      _state = PostsState.error;
      _errorMessage = e.toString();
    } catch (e) {
      _state = PostsState.error;
      _errorMessage = 'Unexpected error: $e';
    }

    notifyListeners();
  }
}
