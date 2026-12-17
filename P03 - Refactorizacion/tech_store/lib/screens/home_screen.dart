import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_text_styles.dart';
import '../widgets/primary_button.dart';
import '../widgets/product_card.dart';
import '../widgets/section_title.dart';

class HomeScreen extends StatelessWidget {
  final List<Product> products;
  final Set<int> favoriteIds;
  final ValueChanged<int> onFavoriteToggle;
  final VoidCallback onNavigateToCatalog;

  const HomeScreen({
    super.key,
    required this.products,
    required this.favoriteIds,
    required this.onFavoriteToggle,
    required this.onNavigateToCatalog,
  });

  @override
  Widget build(BuildContext context) {
    final featuredProducts = products.take(2).toList();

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
            '¡Hola!',
            style: AppTextStyles.screenTitle,
          ),
          const SizedBox(height: AppDimensions.spacingSmall),
          Text(
            'Descubre nuestros productos destacados.',
            style: AppTextStyles.screenSubtitle,
          ),
          const SizedBox(height: AppDimensions.spacingBanner),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(
              AppDimensions.bannerPadding,
            ),
            decoration: BoxDecoration(
              color: AppColors.bannerBackground,
              borderRadius: BorderRadius.circular(
                AppDimensions.bannerRadius,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tecnología para tu día a día',
                  style: AppTextStyles.bannerTitle,
                ),
                const SizedBox(height: AppDimensions.spacingSmall),
                Text(
                  'Encuentra los accesorios que necesitas en nuestra tienda.',
                  style: AppTextStyles.bannerSubtitle,
                ),
                const SizedBox(height: AppDimensions.spacingExtraLarge),
                PrimaryButton(
                  text: 'Ver catálogo',
                  icon: Icons.arrow_forward_rounded,
                  onPressed: onNavigateToCatalog,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.spacingBetweenSections),
          SectionTitle(
            title: 'Productos destacados',
            actionText: 'Ver todos',
            onActionPressed: onNavigateToCatalog,
          ),
          ...featuredProducts.map(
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