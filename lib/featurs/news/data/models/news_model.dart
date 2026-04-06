import 'package:equatable/equatable.dart';

class NewsModel extends Equatable{
  String? status;
  int? totalResults;
  List<Article>? results;
  String? nextPage;

  NewsModel({this.status, this.totalResults, this.results, this.nextPage});

  NewsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalResults = json['totalResults'];
    if (json['results'] != null) {
      results = <Article>[];
      json['results'].forEach((v) {
        results!.add(new Article.fromJson(v));
      });
    }
    nextPage = json['nextPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['totalResults'] = this.totalResults;
    if (this.results != null) {
      data['results'] = this.results!.map((v) => v.toJson()).toList();
    }
    data['nextPage'] = this.nextPage;
    return data;
  }

  @override
  List<Object?> get props => [status, totalResults, results,nextPage];
}

class Article {
  String? articleId;
  String? link;
  String? title;
  String? description;
  String? content;
  List<String>? keywords;
  List<String>? creator;
  String? language;
  List<String>? country;
  List<String>? category;
  String? datatype;
  String? pubDate;
  String? pubDateTZ;
  String? fetchedAt;
  String? imageUrl;
  Null? videoUrl;
  String? sourceId;
  String? sourceName;
  int? sourcePriority;
  String? sourceUrl;
  String? sourceIcon;
  String? sentiment;
  String? sentimentStats;
  String? aiTag;
  String? aiRegion;
  String? aiOrg;
  String? aiSummary;
  bool? duplicate;

  Article(
      {this.articleId,
        this.link,
        this.title,
        this.description,
        this.content,
        this.keywords,
        this.creator,
        this.language,
        this.country,
        this.category,
        this.datatype,
        this.pubDate,
        this.pubDateTZ,
        this.fetchedAt,
        this.imageUrl,
        this.videoUrl,
        this.sourceId,
        this.sourceName,
        this.sourcePriority,
        this.sourceUrl,
        this.sourceIcon,
        this.sentiment,
        this.sentimentStats,
        this.aiTag,
        this.aiRegion,
        this.aiOrg,
        this.aiSummary,
        this.duplicate});

  Article.fromJson(Map<String, dynamic> json) {
    articleId = json['article_id'];
    link = json['link'];
    title = json['title'];
    description = json['description'];
    content = json['content'];
    keywords = (json['keywords'] as List?)?.cast<String>();   // ✅
    creator  = (json['creator']  as List?)?.cast<String>();   // ✅
    language = json['language'];
    country  = (json['country']  as List?)?.cast<String>();   // ✅
    category = (json['category'] as List?)?.cast<String>();   // ✅
    datatype = json['datatype'];
    pubDate = json['pubDate'];
    pubDateTZ = json['pubDateTZ'];
    fetchedAt = json['fetched_at'];
    imageUrl = json['image_url'];
    videoUrl = json['video_url'];
    sourceId = json['source_id'];
    sourceName = json['source_name'];
    sourcePriority = json['source_priority'];
    sourceUrl = json['source_url'];
    sourceIcon = json['source_icon'];
    sentiment = json['sentiment'];
    sentimentStats = json['sentiment_stats'];
    aiTag = json['ai_tag'];
    aiRegion = json['ai_region'];
    aiOrg = json['ai_org'];
    aiSummary = json['ai_summary'];
    duplicate = json['duplicate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['article_id'] = this.articleId;
    data['link'] = this.link;
    data['title'] = this.title;
    data['description'] = this.description;
    data['content'] = this.content;
    data['keywords'] = this.keywords;
    data['creator'] = this.creator;
    data['language'] = this.language;
    data['country'] = this.country;
    data['category'] = this.category;
    data['datatype'] = this.datatype;
    data['pubDate'] = this.pubDate;
    data['pubDateTZ'] = this.pubDateTZ;
    data['fetched_at'] = this.fetchedAt;
    data['image_url'] = this.imageUrl;
    data['video_url'] = this.videoUrl;
    data['source_id'] = this.sourceId;
    data['source_name'] = this.sourceName;
    data['source_priority'] = this.sourcePriority;
    data['source_url'] = this.sourceUrl;
    data['source_icon'] = this.sourceIcon;
    data['sentiment'] = this.sentiment;
    data['sentiment_stats'] = this.sentimentStats;
    data['ai_tag'] = this.aiTag;
    data['ai_region'] = this.aiRegion;
    data['ai_org'] = this.aiOrg;
    data['ai_summary'] = this.aiSummary;
    data['duplicate'] = this.duplicate;
    return data;
  }


}
