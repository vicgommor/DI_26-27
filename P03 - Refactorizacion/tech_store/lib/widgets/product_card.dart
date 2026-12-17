import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_text_styles.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;

  const ProductCard({
    super.key,
    required this.product,
    required this.isFavorite,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: AppDimensions.productCardBottomMargin,
      ),
      padding: const EdgeInsets.all(AppDimensions.spacingExtraLarge),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(
          AppDimensions.productCardRadius,
        ),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Container(
            width: AppDimensions.productImageSize,
            height: AppDimensions.productImageSize,
            decoration: BoxDecoration(
              color: product.color,
              borderRadius: BorderRadius.circular(
                AppDimensions.productImageRadius,
              ),
            ),
            child: Icon(
              product.icon,
              size: 28,
              color: AppColors.productIcon,
            ),
          ),
          const SizedBox(width: AppDimensions.spacingExtraLarge),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name, style: AppTextStyles.productTitle),
                const SizedBox(height: AppDimensions.spacingExtraSmall),
                Text(
                  product.description,
                  style: AppTextStyles.productDescription,
                ),
                const SizedBox(height: AppDimensions.spacingSmall),
                Text(
                  '${product.price.toStringAsFixed(2)} €',
                  style: AppTextStyles.productPrice,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onFavoriteToggle,
            icon: Icon(
              isFavorite
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              color: isFavorite
                  ? AppColors.favorite
                  : AppColors.notFavorite,
            ),
          ),
        ],
      ),
    );
  }
}