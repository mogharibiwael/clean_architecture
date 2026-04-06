import 'package:dartz/dartz.dart';
import '../../../../core/networking/failure.dart';
import '../../domain/entities/news_entity.dart';
import '../../domain/repository/news_repository.dart';
import '../datasource/remote/news_remote_data_source.dart';
import '../mapper/nws_mapper.dart';



class NewsRepositoryImp extends NewsRepository {
  final NewsRemoteDataSource remote;

  NewsRepositoryImp(this.remote);

  @override
  Future<Either<Failure, NewsEntity>> getNews({
    required String apikey,
  }) async {
    final result = await remote.getNews(apiKey: apikey);

    return result.fold(
          (failure) => Left(failure),
          (model)   => Right(NewsMapper.toNewsEntity(model)),
    );
  }
}