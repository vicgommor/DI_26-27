
import 'package:flutter/material.dart';

import '../models/product.dart';

final List<Product> sampleProducts = [
  Product(
    id: 1,
    name: 'Auriculares Studio',
    description: 'Sonido envolvente y conexión inalámbrica.',
    category: 'Audio',
    priceCents: 8999,
    icon: Icons.headphones_rounded,
    color: Color(0xFFE8E5FF),
  ),
  Product(
    id: 2,
    name: 'Smartwatch Active',
    description: 'Controla tu actividad y tus notificaciones.',
    category: 'Wearables',
    priceCents: 12990,
    icon: Icons.watch_rounded,
    color: Color(0xFFE1F2EF),
  ),
  Product(
    id: 3,
    name: 'Altavoz Mini',
    description: 'Un sonido potente en un formato compacto.',
    category: 'Audio',
    priceCents: 4990,
    icon: Icons.speaker_rounded,
    color: Color(0xFFFFEBD9),
  ),
  Product(
    id: 4,
    name: 'Teclado Mecánico',
    description: 'Precisión y comodidad para cada jornada.',
    category: 'Accesorios',
    priceCents: 7450,
    icon: Icons.keyboard_rounded,
    color: Color(0xFFFCE4EC),
  ),
];
