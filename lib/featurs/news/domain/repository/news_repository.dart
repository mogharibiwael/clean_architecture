import 'package:clean_archi/core/networking/failure.dart';
import 'package:clean_archi/featurs/news/domain/entities/news_entity.dart';
import 'package:dartz/dartz.dart';

abstract class NewsRepository {
  Future<Either<Failure,NewsEntity>> getNews({
    required String apikey
});

}