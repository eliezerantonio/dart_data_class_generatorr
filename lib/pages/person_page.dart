import 'package:dart_data_class_generatorr/models/person.dart';
import 'package:flutter/material.dart';

class PersonPage extends StatelessWidget {
  const PersonPage({super.key});

  @override
  Widget build(BuildContext context) {
    final person = Person(
      id: 1,
      name: "Eliezer Antonio",
      email: "eliezer@gmail.com",
    );

    final person2 = person.copyWith(name: "Elisomar");
    
    return Scaffold(
      appBar: AppBar(title: Text(person.name)),
      body: Container(),
    );
  }
}
