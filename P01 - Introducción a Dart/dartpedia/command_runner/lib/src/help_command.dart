import 'dart:async';
import 'arguments.dart';
import 'console.dart';
import 'exceptions.dart';

class HelpCommand extends Command {
  HelpCommand() {
    addFlag(
      'verbose',
      abbr: 'v',
      help: 'When true, prints each command and its options.',
    );

    addOption(
      'command',
      abbr: 'c',
      help: 'Prints verbose usage for the specified command.',
    );
  }

  @override
  String get name => 'help';

  @override
  String get description =>
      'Prints usage information to the command line.';

  @override
  String? get help => 'Prints this usage information';

  @override
  FutureOr<String> run(ArgResults args) async {
    final buffer = StringBuffer();

    buffer.writeln(runner.usage.titleText);

    // Mostramos la ayuda de un comando concreto
    if (args.hasOption('command')) {
      final commandName = args.getOption('command').input;

      final commands = runner.commands.where(
        (command) => command.name == commandName,
      );

      if (commands.isEmpty) {
        throw ArgumentException(
          'Unknown command $commandName',
          name,
        );
      }

      _writeCommand(buffer, commands.first, true);
    } else {
      // Mostramos todos los comandos disponibles
      for (final command in runner.commands) {
        _writeCommand(buffer, command, args.flag('verbose'));
      }
    }

    return buffer.toString();
  }

  void _writeCommand(
    StringBuffer buffer,
    Command command,
    bool verbose,
  ) {
    buffer.writeln(command.usage);

    if (verbose) {
      for (final option in command.options) {
        buffer.writeln('  ${option.usage}');

        if (option.defaultValue != null) {
          buffer.writeln(
            '    Default: ${option.defaultValue}',
          );
        }
      }
    }
  }
}
