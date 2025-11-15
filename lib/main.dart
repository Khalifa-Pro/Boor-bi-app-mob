import 'package:AmNa/models/dette.dart';
import 'package:AmNa/screens/liste_screen.dart';
import 'package:AmNa/screens/login.dart';
import 'package:AmNa/screens/password_page.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  Hive.registerAdapter(DetteAdapter());
  await Hive.openBox<Dette>('dettes');
  await Hive.openBox('settings'); // box pour mot de passe et flag

  runApp(const BoorBiApp());
}

class BoorBiApp extends StatelessWidget {
  const BoorBiApp({super.key});

  @override
  Widget build(BuildContext context) {
    var settingsBox = Hive.box('settings');

    // Vérifier si c’est la première ouverture
    bool isFirstLaunch = settingsBox.get('isFirstLaunch', defaultValue: true);

    return MaterialApp(
      title: 'AmNa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal),
      // home: isFirstLaunch ? const PasswordPage() : const LoginPage(),
      home: isFirstLaunch ? const PasswordPage() : const HomePage(),
    );
  }
}


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF6506ED), // couleur de fond violet
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo AmNa (image avec slogan intégré)
            Image.asset(
              'assets/images/boorBi.png', // chemin de l’image
              width: 250,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 50),

            // Bouton démarrer
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const HomeScreen()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEAE413), // cyan
                foregroundColor: Colors.black, // texte et icône en noir
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              icon: const Icon(Icons.receipt_long, size: 24),
              label: const Text(
                "Démarrer",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
          ],
        ),
      ),
    );
  }
}
