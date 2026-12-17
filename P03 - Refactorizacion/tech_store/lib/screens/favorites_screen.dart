import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_text_styles.dart';
import '../widgets/primary_button.dart';
import '../widgets/product_card.dart';
import '../widgets/section_title.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Product> products;
  final Set<int> favoriteIds;
  final ValueChanged<int> onFavoriteToggle;
  final VoidCallback onNavigateToCatalog;

  const FavoritesScreen({
    super.key,
    required this.products,
    required this.favoriteIds,
    required this.onFavoriteToggle,
    required this.onNavigateToCatalog,
  });

  @override
  Widget build(BuildContext context) {
    final favoriteProducts = products
        .where((product) => favoriteIds.contains(product.id))
        .toList();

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
            'Tus favoritos',
            style: AppTextStyles.screenTitle,
          ),
          const SizedBox(height: AppDimensions.spacingSmall),
          Text(
            'Aquí encontrarás los productos que has guardado.',
            style: AppTextStyles.screenSubtitle,
          ),
          const SizedBox(height: AppDimensions.spacingSection),
          if (favoriteProducts.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(
                AppDimensions.emptyStatePadding,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(
                  AppDimensions.emptyStateRadius,
                ),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.favorite_border_rounded,
                    size: AppDimensions.emptyStateIconSize,
                    color: AppColors.emptyStateIcon,
                  ),
                  const SizedBox(height: AppDimensions.spacingExtraLarge),
                  Text(
                    'Todavía no tienes favoritos',
                    style: AppTextStyles.emptyStateTitle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppDimensions.spacingSmall),
                  Text(
                    'Explora el catálogo y guarda los productos que más te gusten.',
                    style: AppTextStyles.emptyStateSubtitle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppDimensions.spacingExtraLarge),
                  PrimaryButton(
                    text: 'Ir al catálogo',
                    icon: Icons.arrow_forward_rounded,
                    onPressed: onNavigateToCatalog,
                  ),
                ],
              ),
            )
          else ...[
            SectionTitle(
              title: 'Productos guardados (${favoriteProducts.length})',
            ),
            ...favoriteProducts.map(
              (product) => ProductCard(
                product: product,
                isFavorite: true,
                onFavoriteToggle: () => onFavoriteToggle(product.id),
              ),
            ),
          ],
        ],
      ),
    );
  }
}