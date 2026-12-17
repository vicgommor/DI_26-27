# TechStore

Aplicación de una tienda de tecnología desarrollada con Flutter y Dart. El proyecto parte de una aplicación inicial concentrada en un único archivo `main.dart`, que se ha reorganizado para separar responsabilidades y facilitar su mantenimiento.

## Funcionalidades

- Pantalla de inicio con productos destacados.
- Catálogo con todos los productos disponibles.
- Sistema para añadir y quitar productos de favoritos.
- Navegación entre Inicio, Catálogo y Favoritos.
- Visualización del nombre, descripción y precio de cada producto.

## Estructura del proyecto

```text
lib/
├── main.dart
├── data/
│   └── sample_products.dart
├── models/
│   └── product.dart
├── screens/
│   ├── home_screen.dart
│   ├── products_screen.dart
│   └── favorites_screen.dart
├── widgets/
│   ├── product_card.dart
│   ├── section_title.dart
│   └── primary_button.dart
└── theme/
    ├── app_colors.dart
    ├── app_text_styles.dart
    └── app_dimensions.dart
```

## Pasos realizados

### 1. Creación del modelo y los datos

Se ha creado la clase `Product` para representar los productos de la tienda, separando sus propiedades de la interfaz. También se han trasladado los productos de ejemplo a `sample_products.dart`.

Los precios se almacenan como números enteros en céntimos y se utilizan getters y setters para trabajar con ellos en formato decimal.

### 2. Organización del tema

Se han creado archivos para centralizar los colores, los estilos de texto y las dimensiones de la aplicación. Así se evita repetir valores y resulta más sencillo modificar el diseño.

### 3. Creación de widgets reutilizables

Se han separado los componentes que se repiten en distintas pantallas:
- `ProductCard`: muestra la información de un producto y permite gestionar sus favoritos.
- `SectionTitle`: muestra los títulos de las secciones.
- `PrimaryButton`: botón reutilizable con el estilo principal de la aplicación.

### 4. Separación de las pantallas

Se ha dividido el contenido de la aplicación en tres pantallas independientes:
- `HomeScreen`: muestra el contenido principal y los productos destacados.
- `ProductsScreen`: muestra el catálogo completo.
- `FavoritesScreen`: muestra los productos guardados como favoritos.

### 5. Organización del archivo principal

Se ha reorganizado `main.dart`, manteniendo las clases `MyApp` y `StoreApp`. Desde este archivo se configura la aplicación y se gestiona la navegación entre las pantallas, además del estado de los favoritos.
