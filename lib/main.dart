import 'package:flutter/material.dart';
import 'models/student.dart';
import 'screens/student_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final sampleStudents = [
      Student(
        numeroEtudiant: 'S250001',
        prenom: 'Amina',
        nom: 'Diallo',
        className: 'CPA',
        noteFinale: 15.5,
      ),
      Student(
        numeroEtudiant: 'S250002',
        prenom: 'Oumar',
        nom: 'Traoré',
        className: 'CPA',
        noteFinale: 9.0,
      ),
      Student(
        numeroEtudiant: 'S250003',
        prenom: 'Fatou',
        nom: 'Cissé',
        className: 'CPB',
        noteFinale: 12.0,
      ),
      Student(
        numeroEtudiant: 'S250004',
        prenom: 'Bakary',
        nom: 'Coulibaly',
        className: 'CPC',
        noteFinale: 14.4,
      ),
      Student(
        numeroEtudiant: 'S250005',
        prenom: 'Ladji',
        nom: 'Toure',
        className: 'CPB',
        noteFinale: 9.5,
      ),
      Student(
        numeroEtudiant: 'S250006',
        prenom: 'Fatoumata',
        nom: 'Kanta',
        className: 'CPE',
        noteFinale: 13.5,
      ),
      Student(
        numeroEtudiant: 'S250007',
        prenom: 'Batié',
        nom: 'Sidibe',
        className: 'CPD',
        noteFinale: 17.0,
      ),
      Student(
        numeroEtudiant: 'S250008',
        prenom: 'Mamadou',
        nom: 'Soumare',
        className: 'CPA',
        noteFinale: 10.0,
      ),
      Student(
        numeroEtudiant: 'S250009',
        prenom: 'Baïdy',
        nom: 'Ly',
        className: 'CPE',
        noteFinale: 8.0,
      ),
      Student(
        numeroEtudiant: 'S250010',
        prenom: 'Abass',
        nom: 'Sow',
        className: 'CPC',
        noteFinale: 18.0,
      ),
    ];

    return MaterialApp(
      title: 'Gestion des Étudiants',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: StudentListScreen(initialStudents: sampleStudents),
    );
  }
}
