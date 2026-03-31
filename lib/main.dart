import 'package:flutter/material.dart';
import 'package:of21_unit_converter/presentation/providers/converter_provider.dart';
import 'package:of21_unit_converter/presentation/screens/converter_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of our application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider( // not best practise can't access context.read in MyApp class
      create: (context) => ConverterProvider(),
      child: MaterialApp(
        title: 'Unit Converter',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(

          colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const ConverterScreen()
      ),
    );
  }
}

