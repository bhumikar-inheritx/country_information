import 'package:country_information_app/provider/country_provider.dart';
import 'package:country_information_app/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CountryProvider(),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(colorSchemeSeed: Colors.blueAccent),
        home: const Home(),
      ),
    );
  }
}
