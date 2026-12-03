
import 'dart:io';
import 'package:http/http.dart' as http;

const version = '0.0.1';

void main(List<String> arguments) {
  if (arguments.isEmpty || arguments.first == 'help') {
    printUsage();
  } else if (arguments.first == 'version') {
    print('Dartpedia CLI version $version');
  } else if (arguments.first == 'wikipedia') {
    final inputArgs = arguments.length > 1
        ? arguments.sublist(1)
        : null;

    searchWikipedia(inputArgs);
  } else {
    printUsage();
  }
}

void searchWikipedia(List<String>? arguments) async {
  final String articleTitle;

  // Comprobamos si se ha introducido un titulo
  if (arguments == null || arguments.isEmpty) {
    print('Please provide an article title.');
    final input = stdin.readLineSync();

    if (input == null || input.isEmpty) {
      print('No article title provided. Exiting.');
      return;
    }

    articleTitle = input;
  } else {
    articleTitle = arguments.join(' ');
  }

  print('Looking up articles about "$articleTitle". Please wait.');

  // Esperamos a recibir la respuesta de Wikipedia
  final articleContent = await getWikipediaArticle(articleTitle);
  print(articleContent);
}

// Funcion asincrona para consultar la API
Future<String> getWikipediaArticle(String articleTitle) async {
  final url = Uri.https(
    'en.wikipedia.org',
    '/api/rest_v1/page/summary/$articleTitle',
  );

  final response = await http.get(url);

  // Comprobamos si la peticion ha sido correcta
  if (response.statusCode == 200) {
    return response.body;
  }

  return 'Error: ${response.statusCode}';
}

void printUsage() {
  print(
    "The following commands are valid: 'help', 'version', 'wikipedia <ARTICLE-TITLE>'",
  );
}
