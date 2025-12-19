import 'package:flutter/material.dart';
import 'package:flutter_for_college/models/students_model.dart';
import 'package:flutter_for_college/widgets/card_widget.dart';

class CardViewScreen extends StatelessWidget {
  const CardViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<StudentModel> students = [
      StudentModel(fname: 'Anjli', lname: 'Bist', city: 'Kathmandu'),
      StudentModel(fname: 'Apala', lname: 'Lamichhane', city: 'Kathmandu'),
      StudentModel(fname: 'Sneha', lname: 'Manandhar', city: 'Pokhara'),
      StudentModel(fname: 'Kimti', lname: 'Shrestha', city: 'Chitwan'),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('CardView'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];
          return CardWidget(student: student);
        },
      )
    );
  }
}