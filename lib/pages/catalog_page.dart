import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/product_tile.dart';
import 'product_detail_page.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({
    super.key,
    required this.items,
    required this.themeMode,
    required this.onToggleTheme,
  });

  final List<Product> items;
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  void _openDetail(BuildContext context, Product product) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => ProductDetailPage(product: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalog'),
        actions: [
          IconButton(
            iconSize: 24,
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
            onPressed: onToggleTheme,
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;

          if (w < 600) {
            return ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, i) {
                final product = items[i];
                return ProductTile(
                  product: product,
                  onTap: () => _openDetail(context, product),
                );
              },
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: w < 840 ? 2 : 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.8,
            ),
            itemCount: items.length,
            itemBuilder: (context, i) {
              final product = items[i];
              return ProductCard(
                product: product,
                onTap: () => _openDetail(context, product),
              );
            },
          );
        },
      ),
    );
  }
}