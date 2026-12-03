import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';
import 'package:wikipedia/src/model/article.dart';
import 'package:wikipedia/src/model/search_results.dart';
import 'package:wikipedia/src/model/summary.dart';

const String dartLangSummaryJson =
    './test/test_data/dart_lang_summary.json';

const String catExtractJson =
    './test/test_data/cat_extract.json';

const String openSearchResponse =
    './test/test_data/open_search_response.json';

void main() {
  group('Wikipedia JSON models', () {
    test('Deserialize Summary', () async {
      final input = await File(dartLangSummaryJson).readAsString();

      final json = jsonDecode(input) as Map<String, Object?>;

      final summary = Summary.fromJson(json);

      expect(summary.titles.canonical, 'Dart_(programming_language)');
    });

    test('Deserialize Article', () async {
      final input = await File(catExtractJson).readAsString();

      final json = jsonDecode(input) as Map<String, Object?>;

      final articles = Article.listFromJson(json);

      expect(articles.first.title.toLowerCase(), 'cat');
    });

    test('Deserialize SearchResults', () async {
      final input = await File(openSearchResponse).readAsString();

      final json = jsonDecode(input) as List<Object?>;

      final results = SearchResults.fromJson(json);

      expect(results.results.length, greaterThan(1));
    });
  });
}
