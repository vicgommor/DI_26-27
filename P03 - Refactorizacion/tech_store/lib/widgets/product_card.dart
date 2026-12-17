
import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool isFavorite;
  final VoidCallback onFavoritePressed;

  const ProductCard({
    super.key,
    required this.product,
    required this.isFavorite,
    required this.onFavoritePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: AppColors.cardBorder),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(
            color: product.color,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(
            product.icon,
            size: 29,
            color: AppColors.productIcon,
          ),
        ),
        title: Text(
          product.name,
          style: AppTextStyles.productName,
        ),
        subtitle: Text(
          '${product.category} · ${product.description}\n'
          '€${product.price.toStringAsFixed(2)}',
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.productDetails,
        ),
        trailing: IconButton(
          onPressed: onFavoritePressed,
          icon: Icon(
            isFavorite
                ? Icons.favorite_rounded
                : Icons.favorite_border_rounded,
            color: isFavorite
                ? AppColors.favorite
                : AppColors.notFavorite,
          ),
        ),
      ),
    );
  }
}
