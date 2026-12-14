import 'package:flutter/material.dart';
import 'package:namer_app/appState.dart';
import 'package:provider/provider.dart';
import 'package:namer_app/tema.dart';

import 'my_home_page.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  ChangeNotifier funcionContexto (BuildContext context) => Appstate();
  final Color colorbase = Colors.cyanAccent;

  @override
  Widget build(BuildContext context) {

    Tema miTema = Tema(colorbase);
    return ChangeNotifierProvider(
      create: funcionContexto,
      child: MaterialApp(
        title: 'Namer App',
        theme: miTema.getTema(),
        home: MyHomePage(),
      ),
    );
  }
}
