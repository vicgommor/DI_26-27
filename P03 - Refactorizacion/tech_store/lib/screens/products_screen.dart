import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_text_styles.dart';
import '../widgets/product_card.dart';
import '../widgets/section_title.dart';

class ProductsScreen extends StatelessWidget {
  final List<Product> products;
  final Set<int> favoriteIds;
  final ValueChanged<int> onFavoriteToggle;
  final VoidCallback onNavigateToFavorites;

  const ProductsScreen({
    super.key,
    required this.products,
    required this.favoriteIds,
    required this.onFavoriteToggle,
    required this.onNavigateToFavorites,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppDimensions.screenHorizontalPadding,
        AppDimensions.screenTopPadding,
        AppDimensions.screenHorizontalPadding,
        AppDimensions.screenBottomPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Nuestro catálogo',
            style: AppTextStyles.screenTitle,
          ),
          const SizedBox(height: AppDimensions.spacingSmall),
          Text(
            'Explora todos nuestros productos.',
            style: AppTextStyles.screenSubtitle,
          ),
          const SizedBox(height: AppDimensions.spacingExtraLarge),
          OutlinedButton.icon(
            onPressed: onNavigateToFavorites,
            icon: const Icon(Icons.favorite_border_rounded),
            label: const Text('Ver favoritos'),
          ),
          const SizedBox(height: AppDimensions.spacingSection),
          SectionTitle(
            title: 'Todos los productos (${products.length})',
          ),
          ...products.map(
            (product) => ProductCard(
              product: product,
              isFavorite: favoriteIds.contains(product.id),
              onFavoriteToggle: () => onFavoriteToggle(product.id),
            ),
          ),
        ],
      ),
    );
  }
}