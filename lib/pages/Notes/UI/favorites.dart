import 'package:calculator/pages/Notes/providers/notes_providers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoritePage extends StatefulWidget {
  
  const FavoritePage({super.key, });

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}


class _FavoritePageState extends State<FavoritePage> {
   
  @override
  Widget build(BuildContext context) {
    final favoritesNote = context.watch<NotesProviders>();
    final favorites = favoritesNote.getfavoritesNotes;
    return Scaffold(
     appBar: AppBar(
      title: Text("My Favorite"),
      
     ),
     body: Container(
      child: ListView.builder(
        itemCount: favorites.length,
        itemBuilder:  (BuildContext context, index){
          return ListTile(
            title: Text(favorites[index]['title']),
            subtitle: Text(favorites[index]['description']),
          );
      }),
     ),
    );
  }
}