import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Center(
        child: Column(
          children: [
            SizedBox(height: 16,),
            TextFormField(
              decoration: InputDecoration(
              labelText: 'Add first number',
              border: OutlineInputBorder(),
              ),
              validator: (value) {
                
              },
            ),
            SizedBox(height: 15,),
            TextFormField(
              decoration: InputDecoration(
              labelText: 'Add second number',
              border: OutlineInputBorder(),
              ),
            ),
          ],
        )
      ),
    );
  }
}