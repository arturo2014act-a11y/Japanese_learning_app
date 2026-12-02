import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'services/tts_service.dart';
import 'screens/login/login_screen.dart';
import 'screens/menu/menu_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializar Firebase para autenticacion
  await Firebase.initializeApp();

  // Inicializar Supabase para las imagenes de la app
  await Supabase.initialize(
    url: 'https://hypvnahyovpmnkxzbhms.supabase.co',
    publishableKey: 'sb_publishable_EvOEjJYuxzaXua-eFBJM5A_yKVyIN8f',
  );

  // Pre-inicializar el motor de voz en segundo plano
  TtsService.instance.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Si ya hay un usuario con sesion abierta en Firebase, entra directo al menu
    final sesionActiva = FirebaseAuth.instance.currentUser != null;

    return MaterialApp(
      title: 'Kotoba',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFF5A623)),
        useMaterial3: true,
      ),
      home: sesionActiva ? const MenuScreen() : const LoginScreen(),
    );
  }
}
