
import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/primary_button.dart';
import '../widgets/product_card.dart';
import '../widgets/section_title.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Product> products;
  final Set<int> favoriteIds;
  final ValueChanged<int> onToggleFavorite;
  final VoidCallback onOpenCatalog;

  const FavoritesScreen({
    super.key,
    required this.products,
    required this.favoriteIds,
    required this.onToggleFavorite,
    required this.onOpenCatalog,
  });

  @override
  Widget build(BuildContext context) {
    final favoriteProducts = products
        .where((product) => favoriteIds.contains(product.id))
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      children: [
        const Text(
          'Tus favoritos',
          style: AppTextStyles.pageTitle,
        ),
        const SizedBox(height: 6),
        const Text(
          'Aquí encontrarás los productos que has guardado.',
          style: AppTextStyles.smallBody,
        ),
        const SizedBox(height: 22),

        if (favoriteProducts.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.favorite_border_rounded,
                  size: 48,
                  color: AppColors.emptyStateIcon,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Todavía no tienes favoritos',
                  style: AppTextStyles.emptyStateTitle,
                ),
                const SizedBox(height: 6),
                const Text(
                  'Pulsa el corazón de un producto para guardarlo aquí.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.emptyStateDescription,
                ),
                const SizedBox(height: 16),
                PrimaryButton(
                  label: 'Ir al catálogo',
                  icon: Icons.storefront_outlined,
                  onPressed: onOpenCatalog,
                ),
              ],
            ),
          )
        else ...[
          SectionTitle(
            title: 'Productos guardados',
            trailing: Text(
              '${favoriteProducts.length} productos',
              style: AppTextStyles.counter,
            ),
          ),

          const SizedBox(height: 10),

          ...favoriteProducts.map((product) {
            return ProductCard(
              product: product,
              isFavorite: favoriteIds.contains(product.id),
              onFavoritePressed: () => onToggleFavorite(product.id),
            );
          }),
        ],
      ],
    );
  }
}
