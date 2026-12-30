import 'package:flutter/material.dart';
import 'screens/artefact_list_screen.dart';

const String studentId = 'BCS24090005';

void main() => runApp(const HeritageApp());

class HeritageApp extends StatelessWidget {
  const HeritageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Heritage Catalogue',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF00695C)),
      home: const ArtefactListScreen(),
    );
  }
}
