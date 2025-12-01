import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/note.dart';
import '../providers/note_provider.dart';

class NoteTile extends StatelessWidget {
  final Note note;
  const NoteTile({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    final date = DateFormat('yyyy-MM-dd – HH:mm').format(note.createdAt);
    return Card(
      child: ListTile(
        title: Text(note.title),
        subtitle: Text('$date\n${note.content}', maxLines: 3, overflow: TextOverflow.ellipsis),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') {
              Navigator.pushNamed(context, '/edit', arguments: {'note': note});
            } else if (value == 'delete') {
              _confirmDelete(context);
            }
          },
          itemBuilder: (_) => [
            const PopupMenuItem(value: 'edit', child: Text('Modifier')),
            const PopupMenuItem(value: 'delete', child: Text('Supprimer')),
          ],
        ),
        onTap: () => Navigator.pushNamed(context, '/edit', arguments: {'note': note}),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    final provider = Provider.of<NoteProvider>(context, listen: false);
    final messenger = ScaffoldMessenger.of(context);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Supprimer la note'),
        content: const Text('Voulez-vous vraiment supprimer cette note ?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Annuler')),
          TextButton(
            onPressed: () async {
              Navigator.of(ctx).pop(); // close dialog
              // call provider to delete
              await provider.deleteNote(note.id!);
              messenger.showSnackBar(const SnackBar(content: Text('Note supprimée')));
            },
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }
}
