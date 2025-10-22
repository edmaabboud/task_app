import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/failures/exeption.dart';
import '../models/post_model.dart';

abstract class PostRemoteDataSource {
  Future<List<PostModel>> getPosts();
}

class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  final http.Client client;

  PostRemoteDataSourceImpl({required this.client});

  @override
  Future<List<PostModel>> getPosts() async {
    final url =
        Uri.parse('https://my-json-server.typicode.com/Haidar-Mo/demoh/posts');
    final response = await safeHttpRequest(
        () => client.get(url, headers: {'Accept': 'application/json'}));

    final List data = jsonDecode(response.body);
    return data.map((e) => PostModel.fromJson(e)).toList();
  }
}
