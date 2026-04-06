import 'package:clean_archi/featurs/news/data/models/news_model.dart';
import 'package:clean_archi/featurs/news/domain/entities/news_entity.dart';

class NewsMapper {
  static NewsEntity toNewsEntity(NewsModel news) {
    return NewsEntity(
      status: news.status,
      totalResults: news.totalResults,
      nextPage: news.nextPage,
      articles: news.results
          ?.map((e) => ArticleMapper.toArticleEntity(e))
          .toList(),
    );
  }
}

class ArticleMapper {
  static ArticleEntity toArticleEntity(Article article) {
    return ArticleEntity(
      id: article.articleId,
      title: article.title,
      description: article.description,
      content: article.content,
      imageUrl: article.imageUrl,
      sourceName: article.sourceName,
      pubDate: article.pubDate,
    );
  }
}
