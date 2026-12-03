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


### Lección 4 - Organize Dart code with packages and libraries

En esta lección he creado un nuevo paquete llamado command_runner mediante el comando `dart create -t package command_runner` para separar y organizar mejor el código del proyecto.

He creado la clase CommandRunner, que por ahora recibe los argumentos del programa y los muestra por consola.

También he modificado el archivo pubspec.yaml de cli para añadir el nuevo paquete como dependencia local y he simplificado la función main para utilizar la nueva clase.

He comprobado el funcionamiento del programa ejecutando el siguiente comando:

`dart run bin/cli.dart wikipedia Computer_programming`

De momento la búsqueda de Wikipedia deja de estar disponible, ya que se volverá a implementar en las siguientes lecciones.

#### Conceptos trabajados

- Creación de paquetes.
- Importación y exportación de librerías.
- Dependencias locales.
- Organización del código.
- Uso de pubspec.yaml.

#### Problemas encontrados

**Error en el test generado automáticamente**

Al modificar el código del paquete command_runner, el test daba error porque seguía utilizando la clase Awesome, que había sido sustituida por CommandRunner.

Para solucionarlo he eliminado el archivo command_runner_test.dart, ya que más adelante se crearán nuevos tests adaptados al código del proyecto.

**Error al importar el paquete command_runner**

Al modificar el archivo cli.dart, Dart no reconocía el paquete command_runner ni la clase CommandRunner.

He intentado solucionar el problema ejecutando `dart pub get`, pero el error seguía apareciendo.

Finalmente he añadido la dependencia local directamente desde la terminal mediante el comando:

`dart pub add command_runner --path ../command_runner`

Después he actualizado las dependencias y he vuelto a ejecutar el programa, comprobando que funcionaba correctamente.


### Lección 5 - Define classes and objects

En esta lección he creado el archivo arguments.dart dentro del paquete command_runner.

He definido un enum llamado OptionType para diferenciar entre flags y opciones que reciben valores.

También he creado la clase Option con su constructor, atributos y un getter para mostrar el texto de ayuda de cada opción.

Después he creado la clase ArgResults para almacenar los argumentos y opciones introducidos por el usuario.

He exportado el nuevo archivo desde command_runner.dart y he modificado cli.dart para comprobar el funcionamiento de la clase Option.

#### Conceptos trabajados

- Clases y objetos.
- Constructores.
- Parámetros obligatorios y opcionales.
- Getters.
- Enums.
- Maps.
- Records.


### Lección 6 - Structure apps with inheritance

En esta lección he trabajado con la herencia y las clases abstractas.

He creado una clase abstracta llamada CliElement que contiene las propiedades comunes de las opciones y los comandos.

He modificado la clase Option para que herede de CliElement y he creado otra clase abstracta llamada Command.

También he ampliado la clase CommandRunner para poder registrar y ejecutar comandos.

He creado el archivo help_command.dart con una clase que hereda de Command y permite mostrar la información de ayuda del programa.

Por último he modificado cli.dart para registrar el comando help y he comprobado su funcionamiento desde la terminal.

#### Conceptos trabajados

- Herencia.
- Clases abstractas.
- Sobrescritura de métodos con override.
- Encapsulación.
- Atributos privados.
- Polimorfismo.
- FutureOr.
- Operador de cascada.


### Lección 7 - Handle errors gracefully

En esta lección he trabajado con la gestión de errores y excepciones en Dart.

He creado el archivo exceptions.dart con una excepción personalizada llamada ArgumentException que hereda de FormatException.

También he modificado CommandRunner para utilizar bloques try y catch y controlar las excepciones que se producen al ejecutar los comandos.

He ampliado el método parse para comprobar los argumentos introducidos por el usuario y detectar comandos inexistentes, opciones incorrectas o argumentos que faltan.

Por último he modificado cli.dart para mostrar los mensajes de las excepciones por consola.

#### Conceptos trabajados

- Diferencias entre Error y Exception.
- Excepciones personalizadas.
- Bloques try y catch.
- Uso de throw y rethrow.
- Validación de argumentos.
- Funciones callback.

#### Comprobaciones

He probado a introducir comandos inexistentes, opciones incorrectas y opciones sin valor.

El programa muestra el mensaje de la excepción correspondiente sin mostrar toda la traza del error.

También he comprobado que el comando help sigue funcionando correctamente.

### Lección 8 - Extend your app with enums and extensions

En esta lección he creado el archivo console.dart para añadir colores y mejorar la presentación de los mensajes por consola.

He creado un enum llamado ConsoleColor que almacena diferentes colores en formato RGB y contiene métodos para cambiar el color del texto y del fondo.

También he creado una extensión llamada TextRenderUtils para añadir nuevas funcionalidades a la clase String sin tener que modificarla.

Después he exportado el nuevo archivo desde command_runner.dart.

Por último he modificado el archivo de ejemplo del paquete creando un comando llamado PrettyEcho, que muestra las palabras introducidas por el usuario utilizando diferentes colores.

#### Conceptos trabajados

- Enums avanzados.
- Constructores y métodos dentro de enums.
- Extensiones de clases.
- Colores RGB.
- Códigos ANSI.
- Estructura switch.
- Formato de texto.

#### Comprobaciones

He ejecutado el comando echo desde el archivo de ejemplo y he comprobado que las palabras aparecen en diferentes colores.


### Lección 9 - Polish your CLI app

En esta lección he mejorado la presentación y el funcionamiento del comando help.

He modificado la clase HelpCommand utilizando StringBuffer para construir los mensajes de ayuda de forma más eficiente.

También he añadido la funcionalidad de las opciones verbose y command para mostrar información más detallada sobre los comandos disponibles.

He modificado CommandRunner para añadir un nuevo callback llamado onOutput, que permite personalizar la salida del programa.

Por último he actualizado cli.dart para utilizar la función write creada en la lección anterior.

#### Conceptos trabajados

- StringBuffer.
- Construcción de cadenas de texto.
- Funciones callback.
- Personalización de la salida por consola.
- Reutilización de código.
- Programación asíncrona.

#### Comprobaciones

He comprobado el funcionamiento del comando help, la opción verbose y la ayuda de un comando concreto.

También he probado a solicitar información de un comando inexistente para comprobar la gestión de excepciones.


### Lección 10 - Work with JSON data

En esta lección he creado un nuevo paquete llamado wikipedia para gestionar los datos que recibiremos de la API de Wikipedia.

He configurado un workspace mediante un archivo pubspec.yaml en la carpeta dartpedia para gestionar los tres paquetes del proyecto de forma conjunta.

También he añadido resolution: workspace al pubspec.yaml de cada paquete.

Dentro del paquete wikipedia he creado la carpeta model con los siguientes archivos:

- summary.dart: almacena el resumen y la información de un artículo.
- title_set.dart: almacena los diferentes formatos del título.
- article.dart: representa un artículo de Wikipedia.
- search_results.dart: almacena los resultados de una búsqueda.

He utilizado constructores factory y pattern matching para convertir los datos JSON en objetos de Dart.

También he añadido excepciones para controlar los casos en los que los datos recibidos no tienen el formato esperado.

#### Conceptos trabajados

- Formato JSON.
- Serialización y deserialización.
- Constructores factory.
- Pattern matching.
- Maps y listas.
- Modelos de datos.
- Workspaces.
- FormatException.

#### Comprobaciones

He utilizado dart format para formatear el código y dart analyze para comprobar que los modelos no tienen errores.


### Lección 11 - Test your app and code

En esta lección he añadido la dependencia test para realizar pruebas unitarias.

He creado una carpeta test_data con tres archivos JSON de ejemplo para simular las respuestas de Wikipedia.

También he creado el archivo model_test.dart con tres pruebas para comprobar la deserialización de los modelos Summary, Article y SearchResults.

#### Conceptos trabajados

- Tests unitarios.
- Dependencias de desarrollo.
- Funciones group, test y expect.
- Lectura de archivos JSON.
- Matchers.

#### Comprobaciones

He ejecutado los tres tests mediante dart test y he comprobado que los modelos convierten correctamente los datos JSON en objetos de Dart.


### Lección 12 - Fetch data from the internet

En esta lección he añadido la dependencia http al paquete wikipedia.

He creado una carpeta api para separar las peticiones HTTP de los modelos de datos.

Dentro de esta carpeta he creado tres archivos:

- summary.dart: obtiene el resumen de un artículo concreto o aleatorio.
- search.dart: permite buscar artículos mediante un término.
- get_article.dart: obtiene el contenido de un artículo.

He utilizado Uri.https para construir las URLs y añadir los parámetros necesarios para realizar las peticiones.

También he utilizado HttpException para controlar las respuestas incorrectas de la API.

Por último he exportado las funciones y los modelos desde wikipedia.dart para poder utilizarlos desde otros paquetes.

#### Conceptos trabajados

- Peticiones HTTP.
- Parámetros de consulta.
- Construcción de URLs.
- Programación asíncrona.
- HttpException.
- Deserialización de respuestas JSON.

#### Comprobaciones

He eliminado el test generado automáticamente porque utilizaba el contenido original de la librería.

He vuelto a ejecutar los tres tests de la lección anterior para comprobar que los cambios no afectan al funcionamiento de los modelos.


### Lección 13 - Add logging for debugging and monitoring

En esta última lección he integrado los tres paquetes del proyecto para completar la aplicación.

He añadido las dependencias wikipedia y logging al paquete cli.

He creado el archivo logger.dart para configurar un logger que registra los errores del programa en archivos de texto dentro de la carpeta logs.

También he creado dos nuevos comandos:

- SearchCommand: permite buscar artículos de Wikipedia y mostrar el resumen del primer resultado mediante la opción im-feeling-lucky.
- GetArticleCommand: permite obtener el contenido de un artículo concreto.

He exportado los comandos y el logger desde la librería cli y he modificado el archivo principal para registrar todos los comandos mediante CommandRunner.

#### Conceptos trabajados

- Logging.
- Niveles de registro.
- Escritura de archivos.
- Inyección de dependencias.
- Gestión de excepciones.
- Integración de paquetes.
- Reutilización de código.

#### Comprobaciones

He comprobado el funcionamiento de los comandos help, search y article.

También he probado a ejecutar el comando search sin argumentos para provocar una excepción y comprobar que el error queda registrado en el archivo de logs.

## 3. Conclusión

Durante esta práctica he completado las 13 lecciones del tutorial de Dart desarrollando una aplicación de consola que permite buscar y consultar artículos de Wikipedia.

He repasado los conceptos básicos del lenguaje y he trabajado con clases, herencia, programación asíncrona, excepciones, JSON, peticiones HTTP, tests y logging.

También he utilizado Git y GitHub durante todo el desarrollo, realizando commits progresivos para guardar los cambios de cada lección.
