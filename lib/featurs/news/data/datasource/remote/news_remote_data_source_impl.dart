import 'package:dartz/dartz.dart';
import 'package:clean_archi/core/networking/api.dart';
import 'package:clean_archi/core/networking/failure.dart';
import 'package:clean_archi/featurs/news/data/models/news_model.dart';
import 'news_remote_data_source.dart';

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final Api api;
  NewsRemoteDataSourceImpl(this.api);

  @override
  Future<Either<Failure, NewsModel>> getNews({required String apiKey}) async {
    print(apiKey);
    return await api.getData<NewsModel>(
      variables: {"apikey": apiKey},
      fromJson: (json) => NewsModel.fromJson(json),
    );
  }
}