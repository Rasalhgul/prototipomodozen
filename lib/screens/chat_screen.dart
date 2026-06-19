import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mensajes'),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView.separated(
        itemCount: 10,
        separatorBuilder: (context, index) => const Divider(height: 1, color: Colors.white10),
        itemBuilder: (context, index) {
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: CircleAvatar(
              radius: 28,
              backgroundColor: Colors.primaries[index % Colors.primaries.length].shade800,
              child: Text('U${index + 1}', style: const TextStyle(color: Colors.white)),
            ),
            title: Text(
              'Usuario ${index + 1}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              '¡Qué foto tan real! Me encantó la vibra.',
              style: TextStyle(color: Colors.grey[400]),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('10:42 AM', style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
            onTap: () {
              // Simular abrir chat
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Abriendo chat con Usuario ${index + 1}')),
              );
            },
          );
        },
      ),
    );
  }
}