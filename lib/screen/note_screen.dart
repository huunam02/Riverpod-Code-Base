import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_crud/model/note.dart';
import 'package:riverpod_crud/provider/note_provider.dart';
import 'package:riverpod_crud/screen/note_edit_screen.dart';

class NotesListScreen extends StatelessWidget {
  const NotesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppbar(context),
      body: Column(
        children: [
          _buildCategoryFilter(),
          Expanded(child: _buildListItem()),
        ],
      ),
      floatingActionButton: floatingActionButton(context),
    );
  }

  Widget _buildCategoryFilter() {
    return Consumer(
      builder: (context, ref, child) {
        final selectedCategory = ref.watch(categoryFilterProvider);
        final categories = ['All', 'General', 'Work', 'Personal', 'Ideas'];

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            children: categories.map((category) {
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: ChoiceChip(
                  label: Text(category),
                  selected: selectedCategory == category,
                  onSelected: (selected) {
                    if (selected) {
                      ref.read(categoryFilterProvider.notifier).state = category;
                    }
                  },
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }

  AppBar _buildAppbar(BuildContext context) {
    return AppBar(
      title: const Text('My Notes'),
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
    );
  }

  FloatingActionButton floatingActionButton(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const NoteEditorScreen(),
          ),
        );
      },
      child: const Icon(Icons.add),
    );
  }

  Consumer _buildListItem() {
    return Consumer(builder: (_, ref, __) {
      final notes = ref.watch(filteredNotesProvider);
      if (notes.isEmpty) {
        return const Center(child: Text('No notes found.'));
      }
      return ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          final note = notes[index];
          return NoteItemCard(note: note);
        },
      );
    });
  }
}

class NoteItemCard extends ConsumerWidget {
  final Note note;
  const NoteItemCard({super.key, required this.note});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: ListTile(
        title: Text(
          note.title.isNotEmpty ? note.title : 'No Title',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              note.category,
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              note.content,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.redAccent),
          onPressed: () {
            ref.read(notesProvider.notifier).deleteNote(note.id);
          },
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => NoteEditorScreen(note: note),
            ),
          );
        },
      ),
    );
  }
}
