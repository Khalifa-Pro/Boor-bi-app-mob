import 'package:Boor_bi/models/dette.dart';
import 'package:Boor_bi/screens/liste_screen.dart';
import 'package:Boor_bi/screens/login.dart';
import 'package:Boor_bi/screens/password_page.dart';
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
      title: 'Boor_bi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal),
      home: isFirstLaunch ? const PasswordPage() : const LoginPage(),
    );
  }
}


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFCE00B6), // couleur de fond violet
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo Boor_bi (image avec slogan intégré)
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
                backgroundColor: const Color(0xFF00DBDB), // cyan
                foregroundColor: Colors.black, // texte et icône en noir
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              icon: const Icon(Icons.attach_money_rounded, size: 24),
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
