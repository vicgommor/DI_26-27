
import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_text_styles.dart';
import '../widgets/primary_button.dart';
import '../widgets/product_card.dart';
import '../widgets/section_title.dart';

class ProductsScreen extends StatelessWidget {
  final List<Product> products;
  final Set<int> favoriteIds;
  final ValueChanged<int> onToggleFavorite;
  final VoidCallback onOpenFavorites;

  const ProductsScreen({
    super.key,
    required this.products,
    required this.favoriteIds,
    required this.onToggleFavorite,
    required this.onOpenFavorites,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      children: [
        const Text(
          'Todos los productos',
          style: AppTextStyles.pageTitle,
        ),
        const SizedBox(height: 6),
        const Text(
          'Encuentra el producto que mejor se adapta a ti.',
          style: AppTextStyles.smallBody,
        ),
        const SizedBox(height: 16),

        PrimaryButton(
          label: 'Ver mis favoritos',
          icon: Icons.favorite_border_rounded,
          onPressed: onOpenFavorites,
        ),

        const SizedBox(height: 22),

        SectionTitle(
          title: 'Catálogo completo',
          trailing: Text(
            '${products.length} productos',
            style: AppTextStyles.counter,
          ),
        ),

        const SizedBox(height: 10),

        ...products.map((product) {
          return ProductCard(
            product: product,
            isFavorite: favoriteIds.contains(product.id),
            onFavoritePressed: () => onToggleFavorite(product.id),
          );
        }),
      ],
    );
  }
}
