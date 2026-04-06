import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../../../core/networking/api.dart';
import '../../data/datasource/remote/news_remote_data_source.dart';
import '../../data/datasource/remote/news_remote_data_source_impl.dart';
import '../../data/reposeetory/news_repository_imp.dart';
import '../../domain/repository/news_repository.dart';
import '../../domain/usecase/get_news_usecase.dart';
import 'news_controller.dart';
import 'news_state.dart';

// 1️⃣ Api
final apiProvider = Provider<Api>((ref) {
  return Api();
});

// 2️⃣ DataSource
final newsRemoteDataSourceProvider = Provider<NewsRemoteDataSource>((ref) {
  final api = ref.watch(apiProvider);
  return NewsRemoteDataSourceImpl(api);
});

// 3️⃣ Repository
final newsRepositoryProvider = Provider<NewsRepository>((ref) {
  final dataSource = ref.watch(newsRemoteDataSourceProvider);
  return NewsRepositoryImp(dataSource);
});

// 4️⃣ UseCase
final getNewsUseCaseProvider = Provider<GetNewsUseCase>((ref) {
  final repository = ref.watch(newsRepositoryProvider);
  return GetNewsUseCase(repository);
});

// 5️⃣ Controller
final newsControllerProvider = StateNotifierProvider<NewsController, NewsState>((ref) {
  final useCase = ref.watch(getNewsUseCaseProvider);
  return NewsController(useCase);
});