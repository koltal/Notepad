import 'package:calculator/pages/Notes/UI/add_notes.dart';
import 'package:calculator/pages/Notes/UI/favorites.dart';
import 'package:calculator/pages/Notes/providers/notes_providers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Notes extends StatefulWidget {
  const Notes({super.key});

  @override
  State<Notes> createState() => _Task();
}

class _Task extends State<Notes> {
  @override
  Widget build(BuildContext context) {
    final notesData = context.watch<NotesProviders>();
    final userNotesData = notesData.getNotes;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 30, 89, 172),
        title: const Row(
          children: [
            Text('Notes', style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: userNotesData.length,
                itemBuilder: (BuildContext context, index) {
                  final item = userNotesData[index];
                  final isFavorite = notesData.isFavorite(item); // Check if the note is a favorite
                  return ListTile(
                    title: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: const Color.fromARGB(255, 178, 246, 175)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(2),
                            color: const Color.fromARGB(255, 229, 245, 237),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(item['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
                                IconButton(
                                  onPressed: () => notesData.deleteNote(item['id']),
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                ),
                              ],
                            ),
                          ),
                          const Divider(height: 20, thickness: 1, color: Color.fromARGB(255, 208, 206, 206)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: Text(item['description'].toString())),
                              IconButton(
                                onPressed: () {
                                  if (isFavorite) {
                                    notesData.removeFavoriteNote(item['id']); // Remove from favorites
                                  } else {
                                    notesData.addFavoritesNotes(item); // Add to favorites
                                  }
                                },
                                icon: Icon(
                                  Icons.favorite,
                                  color: isFavorite ? Colors.red : Colors.grey, // Change color based on favorite status
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => AddNotePage())),
        backgroundColor: const Color.fromARGB(255, 30, 89, 172),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              children: [
                Icon(Icons.home),
                Text("Home"),
              ],
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => FavoritePage()));
              },
              child: Column(
                children: [
                  Icon(Icons.favorite),
                  Text("Favorite"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}