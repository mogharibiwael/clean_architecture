import 'package:equatable/equatable.dart';

class NewsEntity extends Equatable {
  final String? status;
  final int? totalResults;
  final List<ArticleEntity>? articles;
  final String? nextPage;

  const NewsEntity({
    this.status,
    this.totalResults,
    this.articles,
    this.nextPage,
  });

  @override
  List<Object?> get props => [status, totalResults, articles, nextPage];
}


class ArticleEntity extends Equatable {
  final String? id;
  final String? title;
  final String? description;
  final String? content;
  final String? imageUrl;
  final String? sourceName;
  final String? pubDate;

  const ArticleEntity({
    this.id,
    this.title,
    this.description,
    this.content,
    this.imageUrl,
    this.sourceName,
    this.pubDate,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    content,
    imageUrl,
    sourceName,
    pubDate,
  ];
}