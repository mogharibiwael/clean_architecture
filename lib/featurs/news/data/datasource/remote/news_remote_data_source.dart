
import 'package:clean_archi/featurs/news/data/models/news_model.dart';
import 'package:dartz/dartz.dart';

import '../../../../../core/networking/failure.dart';


abstract class NewsRemoteDataSource {
  Future<Either<Failure, NewsModel>> getNews({required String apiKey});
}