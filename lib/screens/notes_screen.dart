// lib/screens/notes_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/note_provider.dart';
import '../widgets/note_tile.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});
  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  @override
  void initState() {
    super.initState();
    // load notes when screen appears
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<NoteProvider>(context, listen: false).loadNotes();
    });
  }

  void _goToAdd() {
    Navigator.pushNamed(context, '/edit', arguments: {'note': null});
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<NoteProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Mes Notes')),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.notes.isEmpty
              ? const Center(child: Text('Aucune note. Ajoute-en une !'))
              : ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: provider.notes.length,
                  itemBuilder: (context, i) {
                    final note = provider.notes[i];
                    return NoteTile(note: note);
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goToAdd,
        tooltip: 'Ajouter une note',
        child: const Icon(Icons.add),
      ),
    );
  }
}
