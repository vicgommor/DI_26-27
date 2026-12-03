class CommandRunner {
  // Recibe los argumentos del programa
  Future<void> run(List<String> input) async {
    print('CommandRunner received arguments: $input');
  }
}