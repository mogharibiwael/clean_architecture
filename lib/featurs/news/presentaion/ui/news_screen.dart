import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/news_entity.dart';
import '../providers/news_provider.dart';
import '../providers/news_state.dart';

class NewsScreen extends ConsumerStatefulWidget {
  const NewsScreen({super.key});

  @override
  ConsumerState<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends ConsumerState<NewsScreen> {
  @override
  void initState() {
    super.initState();
    // تحميل الأخبار عند فتح الصفحة
    Future.microtask(() =>
        ref.read(newsControllerProvider.notifier).getNews());
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(newsControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Latest News'),
        centerTitle: true,
      ),
      body: switch (state) {

      // ⏳ Loading
        NewsLoading() => const Center(
          child: CircularProgressIndicator(),
        ),

      // ✅ Success
        NewsSuccess() => _buildNewsList(state.news.articles ?? []),

      // ❌ Error
        NewsError() => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 60),
              const SizedBox(height: 12),
              Text(
                state.message,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () =>
                    ref.read(newsControllerProvider.notifier).getNews(),
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
              ),
            ],
          ),
        ),

      // 🔵 Initial
        _ => const SizedBox(),
      },
    );
  }

  Widget _buildNewsList(List<ArticleEntity> articles) {
    if (articles.isEmpty) {
      return const Center(child: Text('No news available'));
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(newsControllerProvider.notifier).getNews(),
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: articles.length,
        itemBuilder: (context, index) {
          final article = articles[index];
          return _NewsCard(article: article);
        },
      ),
    );
  }
}

// ── News Card ────────────────────────────────────────────────
class _NewsCard extends StatelessWidget {
  final ArticleEntity article;

  const _NewsCard({required this.article});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // 🖼️ Image
          if (article.imageUrl != null)
            Image.network(
              article.imageUrl!,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 200,
                color: Colors.grey.shade200,
                child: const Icon(Icons.image_not_supported, size: 50),
              ),
            ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // 📰 Source + Date
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (article.sourceName != null)
                      Chip(
                        label: Text(
                          article.sourceName!,
                          style: const TextStyle(fontSize: 11),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                    if (article.pubDate != null)
                      Text(
                        _formatDate(article.pubDate!),
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 8),

                // 📌 Title
                if (article.title != null)
                  Text(
                    article.title!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                const SizedBox(height: 6),

                // 📝 Description
                if (article.description != null)
                  Text(
                    article.description!,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade700,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(String pubDate) {
    try {
      final date = DateTime.parse(pubDate);
      return '${date.day}/${date.month}/${date.year}';
    } catch (_) {
      return pubDate;
    }
  }
}