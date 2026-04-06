import 'package:clean_archi/core/networking/failure.dart';
import 'package:clean_archi/featurs/news/data/models/news_model.dart';
import 'package:clean_archi/featurs/news/domain/entities/news_entity.dart';
import 'package:clean_archi/featurs/news/domain/repository/news_repository.dart';
import 'package:dartz/dartz.dart';

class GetNewsUseCase {
  final NewsRepository _newsRepository;
  GetNewsUseCase(this._newsRepository);

  Future<Either<Failure,NewsEntity>> call({required String apiKey})async{
    return await _newsRepository.getNews(apikey: apiKey);
  }

}