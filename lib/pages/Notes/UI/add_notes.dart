import 'package:calculator/main.dart';
import 'package:provider/provider.dart';
import 'package:calculator/pages/Notes/providers/notes_providers.dart';
import 'package:flutter/material.dart';

class AddNotePage extends StatelessWidget {
  const AddNotePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<NotesProviders>();
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Notes"),
        actions:  [IconButton(onPressed: provider.addNote, icon: Icon(Icons.check))],
      ),
      body:  Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller:provider.titleController,
                  decoration: InputDecoration(hintText: "Title"),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: provider.descriptionController,
                  maxLines: 5,
                  decoration: InputDecoration(hintText: "Description"),
                ),
              ],
            ),
      ),
    );
  }
}