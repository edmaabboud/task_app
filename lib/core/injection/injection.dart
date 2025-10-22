import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;


import '../../features/commentsPosts/data/datasource/remote_datasource.dart';
import '../../features/commentsPosts/data/repo_impl/repo_impl.dart';
import '../../features/commentsPosts/domain/repo/repo.dart';
import '../../features/commentsPosts/domain/usecases/get_posts_usecase.dart';
import '../../features/commentsPosts/presentation/providers/posts_provider.dart';



final sl = GetIt.instance;

Future<void> init() async {
  // 🔹 External (third-party)
  sl.registerLazySingleton<http.Client>(() => http.Client());

  // 🔹 Data sources
  sl.registerLazySingleton<PostRemoteDataSource>(
        () => PostRemoteDataSourceImpl(client: sl()),
  );

  // 🔹 Repository
  sl.registerLazySingleton<PostRepository>(
        () => PostRepositoryImpl(remoteDataSource: sl()),
  );

  // 🔹 Use cases
  sl.registerLazySingleton(() => GetPostsUseCase(sl()));

  // 🔹 Providers
  sl.registerFactory(
        () => PostsProvider(getPostsUseCase: sl()),
  );
}
