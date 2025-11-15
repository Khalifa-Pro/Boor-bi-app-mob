// import 'package:AmNa/main.dart';
// import 'package:flutter/material.dart';

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   final TextEditingController _usernameController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();

//   String? _error;

//   // Identifiants prédéfinis
//   final String username = "ods-amna1";
//   final String password = "AmnaODS@2025";

//   void _checkLogin() {
//     if (_usernameController.text == username &&
//         _passwordController.text == password) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const HomePage()),
//       );
//     } else {
//       setState(() {
//         _error = "Nom d'utilisateur ou Mot de passe incorrect";
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF6506ED),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(24),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const Text(
//                 "Veuillez entrer vos identifiants",
//                 style: TextStyle(fontSize: 20, color: Colors.white),
//               ),
//               const SizedBox(height: 20),

//               TextField(
//                 controller: _usernameController,
//                 decoration: const InputDecoration(
//                   labelText: "Nom d'utilisateur",
//                   border: OutlineInputBorder(),
//                   prefixIcon: Icon(Icons.person, color: Colors.white),
//                   labelStyle: TextStyle(color: Colors.white),
//                   enabledBorder: OutlineInputBorder(
//                     borderSide: BorderSide(color: Colors.white),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),

//               TextField(
//                 controller: _passwordController,
//                 obscureText: true,
//                 decoration: InputDecoration(
//                   labelText: "Mot de passe",
//                   border: const OutlineInputBorder(),
//                   prefixIcon: const Icon(Icons.lock, color: Colors.white),
//                   labelStyle: const TextStyle(color: Colors.white),
//                   errorText: _error,
//                   enabledBorder: const OutlineInputBorder(
//                     borderSide: BorderSide(color: Colors.white),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),

//               ElevatedButton(
//                 onPressed: _checkLogin,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.white,
//                   foregroundColor: const Color(0xFF6506ED),
//                 ),
//                 child: const Text("Valider"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
