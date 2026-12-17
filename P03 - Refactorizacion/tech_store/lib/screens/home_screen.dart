
import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/primary_button.dart';
import '../widgets/product_card.dart';
import '../widgets/section_title.dart';

class HomeScreen extends StatelessWidget {
  final List<Product> products;
  final Set<int> favoriteIds;
  final ValueChanged<int> onToggleFavorite;
  final VoidCallback onOpenCatalog;

  const HomeScreen({
    super.key,
    required this.products,
    required this.favoriteIds,
    required this.onToggleFavorite,
    required this.onOpenCatalog,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      children: [
        const Text(
          'Hola, bienvenido',
          style: AppTextStyles.greeting,
        ),
        const SizedBox(height: 6),
        const Text(
          'Descubre productos para tu día a día.',
          style: AppTextStyles.body,
        ),
        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.bannerBackground,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'La tecnología que\nva contigo',
                style: AppTextStyles.bannerTitle,
              ),
              const SizedBox(height: 8),
              const Text(
                'Encuentra tus próximos productos favoritos.',
                style: AppTextStyles.bannerSubtitle,
              ),
              const SizedBox(height: 16),
              PrimaryButton(
                label: 'Explorar catálogo',
                icon: Icons.storefront_outlined,
                onPressed: onOpenCatalog,
              ),
            ],
          ),
        ),

        const SizedBox(height: 26),

        SectionTitle(
          title: 'Productos destacados',
          trailing: TextButton(
            onPressed: onOpenCatalog,
            child: const Text(
              'Ver todos',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        ...products.take(2).map((product) {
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
