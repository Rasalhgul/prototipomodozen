import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/analysis_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  runApp(const RealFaceApp());
}

class RealFaceApp extends StatelessWidget {
  const RealFaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RealFace',
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.tealAccent,
          brightness: Brightness.dark,
          primary: Colors.tealAccent,
          secondary: Colors.greenAccent,
          background: const Color(0xFF0F1416), // Tono oscuro con leve verde azulado
          surface: const Color(0xFF182226),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: const Color(0xFF182226),
          indicatorColor: Colors.tealAccent.withOpacity(0.25),
          labelTextStyle: WidgetStateProperty.all(
            const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.tealAccent),
          ),
          iconTheme: WidgetStateProperty.all(const IconThemeData(color: Colors.white70)),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F1416),
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, letterSpacing: 1.5, color: Colors.white),
        ),
        scaffoldBackgroundColor: const Color(0xFF0F1416),
        useMaterial3: true,
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int currentIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    AnalysisScreen(),
    ChatScreen(),
    ProfileScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.analytics),
            label: 'Analizar',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat),
            label: 'Chat',
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            label: 'Ajustes',
          ),
        ],
      ),
    );
  }
}