# P01 - Introducción a Dart

## 1. Preparación del entorno

Para esta práctica voy a utilizar Visual Studio Code. Como ya tenia Flutter y Dart instalados de prácticas anteriores, no ha sido necesario realizar la instalación de nuevo.

He creado un repositorio en GitHub exclusivamente para las prácticas de este módulo.

## 2. Desarrollo del tutorial

### Lección 1 - Build your first app

He creado la carpeta dartpedia y dentro de ella un proyecto de Dart llamado cli mediante el comando `dart create cli`.

Después he ejecutado el proyecto con `dart run` para comprobar que funcionaba correctamente.

He modificado la función main del archivo bin/cli.dart para mostrar por consola el mensaje "Hello, Dart!".

En esta lección he repasado como crear y ejecutar un proyecto de Dart y el funcionamiento básico de la función main.


### Lección 2 - Add interactivity to your app

En esta lección he añadido los comandos help, version y search al programa mediante estructuras if y else.

He creado dos funciones para separar el código, una para mostrar los comandos disponibles y otra para realizar la búsqueda de artículos.

También he utilizado la librería dart:io para poder introducir datos desde la terminal cuando no se proporciona un título como argumento.

Conceptos trabajados:

- Variables const y final.
- Condicionales if y else.
- Listas y argumentos.
- Creación de funciones.
- Control de valores nulos.
- Lectura de datos por consola.

Por ahora la búsqueda de artículos es simulada.

#### Problemas encontrados

Al ejecutar el programa con argumentos, Dart interpretaba los comandos como nombres de paquetes o archivos.

Lo he solucionado indicando la ruta del archivo principal, utilizando `dart run bin/cli.dart` seguido del comando correspondiente.


### Lección 3 - Write asynchronous code

En esta lección he añadido la dependencia http al proyecto para poder realizar peticiones a la API de Wikipedia.

He creado una función asíncrona llamada getWikipediaArticle que recibe el título de un artículo, realiza una petición HTTP y devuelve el contenido de la respuesta.

También he sustituido el comando search por wikipedia y he añadido una comprobación para evitar búsquedas sin título.

Conceptos trabajados:

- Instalación de dependencias.
- Programación asíncrona.
- Future, async y await.
- Peticiones HTTP.
- Comprobación del código de estado de una respuesta.

Ahora el programa obtiene información real de Wikipedia en formato JSON en lugar de simular la búsqueda.
