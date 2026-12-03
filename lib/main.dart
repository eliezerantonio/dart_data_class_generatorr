import 'package:dart_data_class_generatorr/models/custom_button.dart';
import 'package:dart_data_class_generatorr/pages/users_list_page.dart';
import 'package:flutter/material.dart';

import 'pages/person_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dart Data Class Generator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomButton(title: "Person", child: PersonPage()),

            CustomButton(title: "Users", child: UsersListPage()),
          ],
        ),
      ),
    );
  }
}
