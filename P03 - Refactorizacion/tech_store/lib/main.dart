import 'package:flutter/material.dart';

import 'data/sample_products.dart';
import 'screens/favorites_screen.dart';
import 'screens/home_screen.dart';
import 'screens/products_screen.dart';
import 'theme/app_colors.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TechStore',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
        ),
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const StoreApp(),
    );
  }
}

class StoreApp extends StatefulWidget {
  const StoreApp({super.key});

  @override
  State<StoreApp> createState() => _StoreAppState();
}

class _StoreAppState extends State<StoreApp> {
  int currentIndex = 0;

  final Set<int> favoriteIds = {2};

  void toggleFavorite(int productId) {
    setState(() {
      if (favoriteIds.contains(productId)) {
        favoriteIds.remove(productId);
      } else {
        favoriteIds.add(productId);
      }
    });
  }

  void navigateTo(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenTitles = [
      'TechStore',
      'Catálogo',
      'Favoritos',
    ];

    Widget screen;

    switch (currentIndex) {
      case 0:
        screen = HomeScreen(
          products: sampleProducts,
          favoriteIds: favoriteIds,
          onFavoriteToggle: toggleFavorite,
          onNavigateToCatalog: () => navigateTo(1),
        );
        break;

      case 1:
        screen = ProductsScreen(
          products: sampleProducts,
          favoriteIds: favoriteIds,
          onFavoriteToggle: toggleFavorite,
          onNavigateToFavorites: () => navigateTo(2),
        );
        break;

      case 2:
        screen = FavoritesScreen(
          products: sampleProducts,
          favoriteIds: favoriteIds,
          onFavoriteToggle: toggleFavorite,
          onNavigateToCatalog: () => navigateTo(1),
        );
        break;

      default:
        screen = const Center(
          child: Text('Pantalla no encontrada'),
        );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(screenTitles[currentIndex]),
        centerTitle: false,
        backgroundColor: AppColors.background,
      ),
      body: screen,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: navigateTo,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Catálogo',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border_rounded),
            selectedIcon: Icon(Icons.favorite_rounded),
            label: 'Favoritos',
          ),
        ],
      ),
    );
  }
}