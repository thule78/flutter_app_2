import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/category_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    // We delay execution to safely access context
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
          // Loading state
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // Error state
          if (provider.error != null) {
            return Center(
              child: Text(
                'Error: ${provider.error}',
                textAlign: TextAlign.center,
              ),
            );
          }

          // Empty state
          if (provider.categories.isEmpty) {
            return const Center(
              child: Text('No categories found'),
            );
          }

          // Data state
          return ListView.builder(
            itemCount: provider.categories.length,
            itemBuilder: (context, index) {
              final category = provider.categories[index];

              return ListTile(
                title: Text(category.name),
                subtitle: Text(
                  'Articles: ${category.articlesCount}',
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Navigation will be implemented in Layer 2
                },
              );
            },
          );
        },
      ),
    );
  }
}