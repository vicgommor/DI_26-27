import 'dart:io';

const String ansiEscapeLiteral = '\x1B';

// Escribe el texto linea por linea
Future<void> write(String text, {int duration = 50}) async {
  for (final line in text.split('\n')) {
    await _delayedPrint('$line \n', duration: duration);
  }
}

Future<void> _delayedPrint(String text, {int duration = 0}) async {
  await Future<void>.delayed(
    Duration(milliseconds: duration),
    () => stdout.write(text),
  );
}

// Colores de la consola en formato RGB
enum ConsoleColor {
  lightBlue(184, 234, 254),
  red(242, 93, 80),
  yellow(249, 248, 196),
  grey(240, 240, 240),
  white(255, 255, 255);

  const ConsoleColor(this.r, this.g, this.b);

  final int r;
  final int g;
  final int b;

  String get enableForeground =>
      '$ansiEscapeLiteral[38;2;$r;$g;${b}m';

  String get enableBackground =>
      '$ansiEscapeLiteral[48;2;$r;$g;${b}m';

  static String get reset => '$ansiEscapeLiteral[0m';

  String applyForeground(String text) {
    return '$enableForeground$text$reset';
  }

  String applyBackground(String text) {
    return '$enableBackground$text$reset';
  }
}

// Extension para añadir funcionalidades a String
extension TextRenderUtils on String {
  String get errorText => ConsoleColor.red.applyForeground(this);

  String get instructionText =>
      ConsoleColor.yellow.applyForeground(this);

  String get titleText =>
      ConsoleColor.lightBlue.applyForeground(this);

  List<String> splitLinesByLength(int length) {
    final words = split(' ');
    final output = <String>[];
    var line = '';

    for (final word in words) {
      if (line.isNotEmpty && line.length + word.length + 1 > length) {
        output.add(line);
        line = '';
      }

      line = line.isEmpty ? word : '$line $word';
    }

    output.add(line.trim());
    return output;
  }
}
