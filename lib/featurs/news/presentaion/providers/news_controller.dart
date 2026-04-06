import 'package:clean_archi/featurs/news/domain/usecase/get_news_usecase.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'news_state.dart';

class NewsController extends StateNotifier<NewsState> {
  final GetNewsUseCase getNewsUseCase;
  NewsController(this.getNewsUseCase):super(const NewsInitial());


  Future<void> getNews()async {
    final apiKey = dotenv.env['NEWS_API_KEY'];
    final result=await getNewsUseCase(apiKey: apiKey!);

    result.fold(
            (failure)=>state=NewsError(failure.message),
            (articles)=>state=NewsSuccess(articles)

    );



  }
}

