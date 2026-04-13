import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_crud/model/note.dart';
import 'package:uuid/uuid.dart';

final categoryFilterProvider = StateProvider<String>((ref) => 'All');

final filteredNotesProvider = Provider<List<Note>>((ref) {
  final filter = ref.watch(categoryFilterProvider);
  final notes = ref.watch(notesProvider);

  if (filter == 'All') {
    return notes;
  }
  return notes.where((note) => note.category == filter).toList();
});

final notesProvider = NotifierProvider<NotesNotifier, List<Note>>(() {
  return NotesNotifier();
});

class NotesNotifier extends Notifier<List<Note>> {
  @override
  List<Note> build() {
    return [];
  }

  void addNote(String title, String content, [String category = 'General']) {
    if (title.isEmpty && content.isEmpty) return;

    final newNote = Note(
      id: const Uuid().v4(),
      title: title,
      content: content,
      category: category,
      createdAt: DateTime.now(),
    );
    state = [...state, newNote];
  }

  void updateNote(String id, String title, String content, [String? category]) {
    state = [
      for (final note in state)
        if (note.id == id)
          note.copyWith(title: title, content: content, category: category ?? note.category)
        else
          note,
    ];
  }

  void deleteNote(String id) {
    state = state.where((note) => note.id != id).toList();
  }
}
