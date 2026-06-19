import 'package:flutter/material.dart';
import '../state.dart';
import 'analysis_screen.dart'; // Para poder navegar al escáner

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Cambiamos el texto por nuestro nuevo Logo
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/logo.png',
              height: 32, // Tamaño adecuado para el AppBar
            ),
            const SizedBox(width: 10),
            const Text(
              'RealFace',
              style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2),
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: ValueListenableBuilder<bool>(
        valueListenable: zenModeNotifier,
        builder: (context, isZen, child) {
          if (isZen) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.self_improvement, size: 100, color: Colors.tealAccent),
                    const SizedBox(height: 24),
                    const Text(
                      'Modo Zen Activado',
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.tealAccent),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Tu feed está en pausa. Tómate un respiro, disfruta de tu entorno y reconecta con el mundo real.\n\nPuedes desactivarlo cuando desees en los Ajustes.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.white70, height: 1.5),
                    ),
                  ],
                ),
              ),
            );
          }
          return ListView.builder(
            itemCount: 5,
            itemBuilder: (context, index) {
              // Pasamos el index para variar los sellos
              return PostCard(index: index);
            },
          );
        },
      ),
      // Nuevo Botón Flotante para subir foto
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AnalysisScreen()),
          );
        },
        backgroundColor: Colors.greenAccent,
        icon: const Icon(Icons.add_a_photo, color: Colors.black),
        label: const Text(
          'Subir Foto',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class PostCard extends StatelessWidget {
  final int index;
  const PostCard({super.key, required this.index});

  void _showRealCommentsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Comentarios', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 16),
              ListTile(
                leading: const CircleAvatar(backgroundColor: Colors.blueAccent, child: Icon(Icons.person, color: Colors.white)),
                title: const Text('Usuario Feliz', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                subtitle: const Text('¡Qué increíble foto, me encanta la naturalidad!', style: TextStyle(color: Colors.white70)),
              ),
              ListTile(
                leading: const CircleAvatar(backgroundColor: Colors.pinkAccent, child: Icon(Icons.person, color: Colors.white)),
                title: const Text('Ana Perez', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                subtitle: const Text('Wow, se ve espectacular 🔥', style: TextStyle(color: Colors.white70)),
              ),
              const SizedBox(height: 24),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[800], foregroundColor: Colors.white),
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cerrar'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showExplanationSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Sistema de Bienestar RealFace', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 16),
              const Text('¿Por qué ocultamos los likes y mensajes?', style: TextStyle(color: Colors.greenAccent, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('1. Análisis de Bienestar: Detectamos que la competencia por números genera ansiedad. Para proteger tu salud mental, priorizamos la calidad sobre la cantidad.', style: TextStyle(color: Colors.white70, fontSize: 15)),
              const SizedBox(height: 12),
              const Text('2. Filtro de Autenticidad: Al activar esta función, el algoritmo oculta las métricas para enfocarnos en el contenido real, evitando la presión social.', style: TextStyle(color: Colors.white70, fontSize: 15)),
              const SizedBox(height: 24),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.greenAccent, foregroundColor: Colors.black),
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Entendido'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Definimos variedad de insignias basadas en el index
    final List<Map<String, dynamic>> badges = [
      {'icon': Icons.verified, 'text': 'Imagen Real', 'color': Colors.green},
      {'icon': Icons.spa, 'text': 'Sin filtros detectados', 'color': Colors.tealAccent},
      {'icon': Icons.camera_alt, 'text': 'Foto Auténtica', 'color': Colors.blueAccent},
      {'icon': Icons.eco, 'text': '100% Natural', 'color': Colors.lightGreenAccent},
      {'icon': Icons.fact_check, 'text': 'Verificado', 'color': Colors.indigoAccent},
    ];

    final badge = badges[index % badges.length];

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header del Post
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: Text('Usuario Auténtico $index', style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Hace un par de horas'),
            trailing: const Icon(Icons.more_vert),
          ),
          
          // Imagen del Post
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              image: DecorationImage(
                image: NetworkImage('https://picsum.photos/400/300?random=$index'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Sección de Autenticidad y Mensajes Positivos
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Badge de Autenticidad Dinámico
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: badge['color'].withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: badge['color']),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(badge['icon'], color: badge['color'], size: 16),
                      const SizedBox(width: 6),
                      Text(
                        badge['text'],
                        style: TextStyle(color: badge['color'], fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                
                // Descripción
                const Text(
                  'Mostrando mi verdadero yo sin ediciones. Apreciando lo simple de la vida. ✨',
                  style: TextStyle(fontSize: 15),
                ),
                const SizedBox(height: 12),
                
                // Mensaje Positivo en lugar de Likes o mostrar los números reales
                ValueListenableBuilder<bool>(
                  valueListenable: hideMetricsNotifier,
                  builder: (context, isHidden, child) {
                    if (isHidden) {
                      return Row(
                        children: [
                          Icon(Icons.favorite_rounded, color: Colors.pink[300], size: 24),
                          const SizedBox(width: 16),
                          GestureDetector(
                            onTap: () => _showExplanationSheet(context),
                            child: const Icon(Icons.chat_bubble_outline, color: Colors.white, size: 24),
                          ),
                        ],
                      );
                    } else {
                      return Row(
                        children: [
                          const Icon(Icons.favorite_border, color: Colors.white, size: 24),
                          const SizedBox(width: 8),
                          Text('${(index + 1) * 342} likes', style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(width: 16),
                          GestureDetector(
                            onTap: () => _showRealCommentsSheet(context),
                            child: const Icon(Icons.chat_bubble_outline, color: Colors.white, size: 24),
                          ),
                          const SizedBox(width: 8),
                          Text('${(index + 1) * 12} comentarios', style: const TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}