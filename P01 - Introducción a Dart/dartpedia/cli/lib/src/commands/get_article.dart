import 'dart:async';
import 'dart:io';

import 'package:command_runner/command_runner.dart';
import 'package:logging/logging.dart';
import 'package:wikipedia/wikipedia.dart';

class GetArticleCommand extends Command {
  GetArticleCommand({required this.logger});

  final Logger logger;

  @override
  String get name => 'article';

  @override
  String get description => 'Read an article from Wikipedia';

  @override
  String get help => 'Gets an article by its Wikipedia title.';

  @override
  String get defaultValue => 'cat';

  @override
  String get valueHelp => 'STRING';

  @override
  FutureOr<String> run(ArgResults args) async {
    try {
      final title = args.commandArg ?? defaultValue;

      final articles = await getArticleByTitle(title);

      if (articles.isEmpty) {
        return 'Article not found.';
      }

      final article = articles.first;

      final buffer = StringBuffer(
        '\n=== ${article.title.titleText} ===\n\n',
      );

      buffer.write(
        article.extract.split(' ').take(500).join(' '),
      );

      return buffer.toString();
    } on HttpException catch (e) {
      logger
        ..warning(e.message)
        ..warning(e.uri)
        ..info(usage);

      return e.message;
    } on FormatException catch (e) {
      logger
        ..warning(e.message)
        ..warning(e.source)
        ..info(usage);

      return e.message;
    }
  }
}
