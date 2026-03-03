import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/article_provider.dart';

class CategoryArticlesScreen extends StatefulWidget {
  const CategoryArticlesScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  final int categoryId;
  final String categoryName;

  @override
  State<CategoryArticlesScreen> createState() => _CategoryArticlesScreenState();
}

class _CategoryArticlesScreenState extends State<CategoryArticlesScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<ArticleProvider>().loadArticlesByCategory(
            categoryId: widget.categoryId,
            page: 1,
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName),
      ),
      body: Consumer<ArticleProvider>(
        builder: (context, provider, child) {
          final isLoading = provider.isLoading(widget.categoryId);
          final error = provider.error(widget.categoryId);
          final articles = provider.getArticles(widget.categoryId);

          if (isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (error != null) {
            return Center(
              child: Text(
                'Error: $error',
                textAlign: TextAlign.center,
              ),
            );
          }

          if (articles.isEmpty) {
            return const Center(child: Text('No articles found'));
          }

          return ListView.separated(
            itemCount: articles.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final a = articles[index];

              return ListTile(
                title: Text(a.title),
                subtitle: Text(
                  '${a.author ?? ''} • ${a.publishDate ?? ''}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  // Layer 3 will handle detail screen navigation
                },
              );
            },
          );
        },
      ),
    );
  }
}