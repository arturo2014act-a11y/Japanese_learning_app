import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/login/login_screen.dart';
import 'screens/menu/menu_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializar Supabase (la sesion se guarda automaticamente)
  await Supabase.initialize(
    url: 'https://hypvnahyovpmnkxzbhms.supabase.co',
    publishableKey: 'sb_publishable_EvOEjJYuxzaXua-eFBJM5A_yKVyIN8f',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Si ya hay una sesion activa, entra directo al menu
    final sesionActiva = Supabase.instance.client.auth.currentSession != null;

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
