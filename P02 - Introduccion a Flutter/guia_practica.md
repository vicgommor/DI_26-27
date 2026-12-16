# Mi primera aplicación Flutter

**Autora:** Victoria Gómez Moreno

## 1. Introducción

En esta práctica se va a desarrollar una aplicación Flutter siguiendo el codelab oficial de Google.

La aplicación consiste en un generador de nombres aleatorios que permite generar nuevas combinaciones de palabras, guardarlas como favoritas y consultarlas desde otra pantalla.

## 2. Creación del proyecto

Para comenzar, he creado un proyecto vacío de Flutter llamado `namer_app`
Una vez creado el proyecto, he comprobado su funcionamiento ejecutándolo antes de comenzar a implementar las funcionalidades.

## 3. Creación y configuración del proyecto

He creado un nuevo proyecto Flutter llamado `namer_app`.

A continuación, he configurado los archivos iniciales del proyecto siguiendo las indicaciones del codelab, incluyendo las dependencias necesarias en el archivo `pubspec.yaml`.

Para instalar las dependencias he ejecutado:

```bash
flutter pub get
```

Una vez configurado el proyecto, he comprobado que la aplicación se ejecuta correctamente.

## 4. Implementación del botón Next

En este apartado he añadido un botón mediante `ElevatedButton` que permite generar nuevas combinaciones de palabras aleatorias.

Para ello, he creado el método `getNext()` en la clase `MyAppState`, que genera una nueva combinación mediante `WordPair.random()` y actualiza la interfaz utilizando `notifyListeners()`.

Finalmente, he asociado este método al evento `onPressed` del botón para que se ejecute cada vez que el usuario pulse Next.

## 5. Mejora del diseño de la aplicación

En este apartado he mejorado la apariencia de la aplicación siguiendo el código proporcionado en el codelab.

He extraído la visualización de las palabras a un widget independiente llamado `BigCard`, utilizando `Card` y `Padding` para mejorar su presentación.

También he utilizado `Theme.of(context)` para adaptar los colores y el estilo del texto al tema de la aplicación.

Por último, he centrado los elementos de la pantalla y añadido separación entre ellos para conseguir un diseño más organizado.

## 6. Implementación de favoritos

En este apartado he añadido la funcionalidad de guardar combinaciones de palabras como favoritas.

Para ello, se ha incorporado una lista llamada `favorites` y el método `toggleFavorite()` en la clase `MyAppState`, que permite añadir o eliminar la combinación actual de la lista de favoritos.

También he añadido un botón Like con un icono de corazón que cambia dependiendo de si la combinación está guardada como favorita o no.

Finalmente, he utilizado un widget `Row` para colocar los botones Like y Next uno al lado del otro.

## 7. Agrega un riel de navegación

En este apartado he añadido un menú lateral mediante el widget `NavigationRail` para navegar entre las páginas Home y Favorites.

He trasladado el contenido del generador de palabras a un nuevo archivo llamado `generator_page.dart` y convertido `MyHomePage` en un `StatefulWidget`.

Mediante la variable `selectedIndex` y el método `setState()` se controla la página seleccionada.

También he utilizado `LayoutBuilder` para adaptar el menú de navegación al ancho de la ventana.

Por el momento, la página de favoritos muestra un `Placeholder`.

## 8. Agregar nueva página

En este apartado he creado un nuevo archivo llamado `favorites_page.dart` que contiene el widget `FavoritesPage`.

Esta página permite consultar las combinaciones de palabras guardadas como favoritas mediante un `ListView` y un `ListTile` para cada elemento.

Si no hay ningún favorito guardado, se muestra un mensaje indicando que la lista está vacía.

Por último, he sustituido el `Placeholder` de `MyHomePage` por `FavoritesPage` para acceder a esta pantalla desde el menú de navegación.

## 9. Conclusión

Tras completar los pasos del codelab, he obtenido una aplicación Flutter que permite generar combinaciones aleatorias de palabras, guardarlas como favoritas y consultarlas desde una pantalla independiente.

Durante la práctica he trabajado con diferentes widgets de Flutter, la gestión del estado mediante `Provider` y `ChangeNotifier`, la navegación y la adaptación de la interfaz al tamaño de la pantalla.

He realizado la práctica siguiendo el código del codelab oficial desde Visual Studio Code, organizando las clases en archivos independientes y sin utilizar Google Antigravity.

Finalmente, he comprobado el funcionamiento de todas las funcionalidades de la aplicación.


