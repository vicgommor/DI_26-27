import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTextStyles {
  static const TextStyle screenTitle = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: AppColors.title,
  );

  static const TextStyle screenSubtitle = TextStyle(
    fontSize: 14,
    color: AppColors.subtitle,
  );

  static const TextStyle bannerTitle = TextStyle(
    fontSize: 21,
    fontWeight: FontWeight.bold,
    color: AppColors.title,
  );

  static const TextStyle bannerSubtitle = TextStyle(
    fontSize: 14,
    height: 1.5,
    color: AppColors.secondaryText,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.title,
  );

  static const TextStyle productTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.bold,
    color: AppColors.title,
  );

  static const TextStyle productDescription = TextStyle(
    fontSize: 12,
    height: 1.4,
    color: AppColors.subtitle,
  );

  static const TextStyle productPrice = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );

  static const TextStyle emptyStateTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.bold,
    color: AppColors.title,
  );

  static const TextStyle emptyStateSubtitle = TextStyle(
    fontSize: 13,
    height: 1.5,
    color: AppColors.subtitle,
  );
}