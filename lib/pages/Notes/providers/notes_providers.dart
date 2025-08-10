import 'package:flutter/material.dart';

class NotesProviders extends ChangeNotifier {
   List<Map<String, dynamic>> _notes = [];
    List<Map<String, dynamic>> _favoriteNotes = [];
  List<Map<String, dynamic>> get getNotes =>_notes;
  List<Map<String, dynamic>> get getfavoritesNotes =>_favoriteNotes;
 
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  void addNote( ){
     DateTime date = DateTime.now();
    Map<String, dynamic> note = {
      "id": date.toString(),
      "title": titleController.text,
      "description": descriptionController.text,
      
    };
    _notes.add(note);
    notifyListeners();
    titleController.clear();
    descriptionController.clear();
    print(_notes);

  }

  void deleteNote(String id){
     _notes.removeWhere((note) => note["id"] == id); 
     notifyListeners();
  }

  void addFavoritesNotes(Map<String, dynamic> favoriteNote) {
    if (!_favoriteNotes.any((note) => note["id"] == favoriteNote["id"])) {
      _favoriteNotes.add(favoriteNote);
      notifyListeners();
    }
  }

  void removeFavoriteNote(String id) {
    _favoriteNotes.removeWhere((note) => note["id"] == id);
    notifyListeners();
  }

  bool isFavorite(Map<String, dynamic> note) {
    return _favoriteNotes.any((favNote) => favNote["id"] == note["id"]);
  }
}

