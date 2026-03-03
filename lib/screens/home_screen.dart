import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/category_provider.dart';
import 'category_articles_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    // Safe call using context after widget is mounted
    Future.microtask(() {
      context.read<CategoryProvider>().loadCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
      ),
      body: Consumer<CategoryProvider>(
        builder: (context, provider, child) {
          // 1) Loading state
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // 2) Error state
          if (provider.error != null) {
            return Center(
              child: Text(
                'Error: ${provider.error}',
                textAlign: TextAlign.center,
              ),
            );
          }

          // 3) Empty state
          if (provider.categories.isEmpty) {
            return const Center(
              child: Text('No categories found'),
            );
          }

          // 4) Data state
          return ListView.separated(
            itemCount: provider.categories.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final category = provider.categories[index];

              return ListTile(
                title: Text(category.name),
                subtitle: Text('Articles: ${category.articlesCount}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CategoryArticlesScreen(
                        categoryId: category.id,
                        categoryName: category.name,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}