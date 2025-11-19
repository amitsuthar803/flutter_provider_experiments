import 'package:flutter/material.dart';
import 'package:monthly/models/person.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    Person person = Person(
      name: 'amit suthar',
      age: 25,
      email: 'amisuthar803@gmail.com',
    );

    return Scaffold(
      appBar: AppBar(title: Text('Welcome Page')),
      body: Center(
        child: ListView.builder(
          itemCount: 5,
          itemBuilder: (context, index) {
            return ListTile(
              leading: Text(person.name),
              title: Text(person.email),
              subtitle: Text(person.age.toString()),
            );
          },
        ),
      ),
    );
  }
}
