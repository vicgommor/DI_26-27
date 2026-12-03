class SearchResult {
  SearchResult({required this.title, required this.url});

  final String title;
  final String url;
}

class SearchResults {
  SearchResults(this.results, {this.searchTerm});

  final List<SearchResult> results;
  final String? searchTerm;

  // Convierte la respuesta JSON en resultados de busqueda
  factory SearchResults.fromJson(List<Object?> json) {
    final results = <SearchResult>[];

    if (json case [String searchTerm, List articleTitles, List _, List urls]) {
      for (int i = 0; i < articleTitles.length; i++) {
        results.add(
          SearchResult(
            title: articleTitles[i] as String,
            url: urls[i] as String,
          ),
        );
      }

      return SearchResults(results, searchTerm: searchTerm);
    }

    throw FormatException('Could not deserialize SearchResults, json=$json');
  }

  @override
  String toString() {
    final pretty = StringBuffer();

    for (final result in results) {
      pretty.writeln(result.url);
    }

    return '\n SearchResults for $searchTerm: \n$pretty';
  }
}
