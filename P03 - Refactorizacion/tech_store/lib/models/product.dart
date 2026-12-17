
import 'package:flutter/material.dart';

class Product {
  final int id;
  final String name;
  final String description;
  final String category;
  final IconData icon;
  final Color color;

  int _priceCents;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required int priceCents,
    required this.icon,
    required this.color,
  }) : _priceCents = priceCents;

  // Getter: devuelve el precio en euros como decimal.
  double get price => _priceCents / 100;

  // Setter: recibe el precio en euros y lo almacena en céntimos.
  set price(double value) {
    _priceCents = (value * 100).round();
  }

  // Getter y setter para acceder directamente a los céntimos.
  int get priceCents => _priceCents;

  set priceCents(int value) {
    _priceCents = value;
  }
}
