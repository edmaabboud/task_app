import '../../../../core/failures/exeption.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/repo/repo.dart';
import '../datasource/remote_datasource.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource remoteDataSource;

  PostRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<PostEntity>> getPosts() async {
    try {
      return await remoteDataSource.getPosts();
    } on OfflineException {
      rethrow;
    } on ServerWithReturnedMessageException {
      rethrow;
    } catch (e) {
      throw ServerException();
    }
  }
}
