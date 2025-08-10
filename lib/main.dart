// import 'package:calculator/pages/home.dart';
import 'package:calculator/pages/Notes/UI/notes.dart';
import 'package:calculator/pages/Notes/providers/notes_providers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  
  
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MultiProvider(
      providers: [ChangeNotifierProvider(create: (_)=> NotesProviders())],
      child: MaterialApp(
       
         debugShowCheckedModeBanner: false, 
        home:  Notes(),
        
      ),
    );
  }
}
