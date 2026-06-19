import 'package:flutter/material.dart';
import '../state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _showSecurityDialog(BuildContext context) {
    final TextEditingController ageController = TextEditingController();
    final TextEditingController userController = TextEditingController();
    final TextEditingController passController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text('Seguridad y Control Parental', style: TextStyle(color: Colors.greenAccent)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Para desactivar el Modo Bienestar, verifica tu identidad y edad.', style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 16),
                TextField(
                  controller: ageController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Ingresa tu edad',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.cake),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: userController,
                  decoration: const InputDecoration(
                    labelText: 'Usuario',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: passController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Contraseña',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.greenAccent, foregroundColor: Colors.black),
              onPressed: () {
                final age = int.tryParse(ageController.text) ?? 0;
                final user = userController.text.trim().toLowerCase();
                final pass = passController.text.trim();

                if (age >= 18 && user == 'axel' && pass == '2323') {
                  hideMetricsNotifier.value = false;
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Credenciales válidas. Comentarios visibles.'), backgroundColor: Colors.green),
                  );
                } else {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Datos incorrectos o edad insuficiente.'), backgroundColor: Colors.redAccent),
                  );
                }
              },
              child: const Text('Desbloquear'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajustes y Bienestar'),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Bienestar Digital',
              style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          ValueListenableBuilder<bool>(
            valueListenable: zenModeNotifier,
            builder: (context, isZen, child) {
              return SwitchListTile(
                title: const Text('Modo Zen (Desconexión Total)'),
                subtitle: const Text('Silencia distracciones y bloquea el feed para enfocarte en tu día.'),
                value: isZen,
                onChanged: (bool value) {
                  zenModeNotifier.value = value;
                },
                activeColor: Colors.tealAccent,
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.timer),
            title: const Text('Tiempo en pantalla'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          const Divider(color: Colors.white10),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Privacidad',
              style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          ValueListenableBuilder<bool>(
            valueListenable: hideMetricsNotifier,
            builder: (context, isHidden, child) {
              return SwitchListTile(
                title: const Text('Ocultar comentarios públicos y likes'),
                subtitle: const Text('Modo Bienestar: Oculta likes y comentarios para reducir la presión social.'),
                value: isHidden,
                onChanged: (bool value) {
                  if (!value) {
                    _showSecurityDialog(context);
                  } else {
                    hideMetricsNotifier.value = true;
                  }
                },
                activeColor: Colors.greenAccent,
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.lock),
            title: const Text('Cuenta y Seguridad'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          const Divider(color: Colors.white10),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Acerca de RealFace'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.exit_to_app, color: Colors.redAccent),
            title: const Text('Cerrar sesión', style: TextStyle(color: Colors.redAccent)),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}