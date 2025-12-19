// import 'package:flutter/material.dart';
// import 'package:uuid/uuid.dart';

// class EmployeeDetailsScreen extends StatefulWidget {
//   const EmployeeDetailsScreen({super.key});

//   @override
//   State<EmployeeDetailsScreen> createState() => _EmployeeDetailsScreenState();
// }

// class _EmployeeDetailsScreenState extends State<EmployeeDetailsScreen> {
//   final TextEditingController _nameController = TextEditingController();

//   String? gender = "Male";
//   String? department;
//   String employeeId = "";

//   @override
//   void initState() {
//     super.initState();
//     // Auto-generate UUID v4
//     employeeId = const Uuid().v4();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Employee Details"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ListView(
//           children: [
//             /// Employee ID (auto generated, shown on subtitle)
//             ListTile(
//               title: const Text("Employee ID"),
//               subtitle: Text(employeeId),
//             ),

//             const SizedBox(height: 20),

//             /// Full Name
//             TextFormField(
//               controller: _nameController,
//               decoration: const InputDecoration(
//                 labelText: "Full Name",
//                 border: OutlineInputBorder(),
//               ),
//             ),

//             const SizedBox(height: 20),

//             /// Gender
//             const Text(
//               "Gender",
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//             ),
//             Row(
//               children: [
//                 Radio<String>(
//                   value: "Male",
//                   groupValue: gender,
//                   onChanged: (val) => setState(() => gender = val),
//                 ),
//                 const Text("Male"),
//                 Radio<String>(
//                   value: "Female",
//                   groupValue: gender,
//                   onChanged: (val) => setState(() => gender = val),
//                 ),
//                 const Text("Female"),
//               ],
//             ),

//             const SizedBox(height: 20),

//             /// Department dropdown
//             DropdownButtonFormField<String>(
//               decoration: const InputDecoration(
//                 labelText: "Department",
//                 border: OutlineInputBorder(),
//               ),
//               items: const [
//                 DropdownMenuItem(value: "IT", child: Text("IT")),
//                 DropdownMenuItem(value: "Sales", child: Text("Sales")),
//                 DropdownMenuItem(value: "Support", child: Text("Support")),
//               ],
//               onChanged: (value) {
//                 setState(() => department = value);
//               },
//             ),

//             const SizedBox(height: 30),

//             /// Submit Button
//             ElevatedButton(
//               onPressed: () {
//                 if (_nameController.text.isEmpty || department == null) {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(content: Text("Please fill all fields")),
//                   );
//                   return;
//                 }

//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: Text("Saved Employee: $employeeId"),
//                   ),
//                 );
//               },
//               child: const Text("Save"),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
