// ---- edit_screen.dart ----
import 'package:flutter/material.dart';
import 'package:Boor_bi/models/dette.dart';

class EditDebtScreen extends StatefulWidget {
  final Dette dette;
  final VoidCallback onUpdate;

  const EditDebtScreen({super.key, required this.dette, required this.onUpdate});

  @override
  State<EditDebtScreen> createState() => _EditDebtScreenState();
}

class _EditDebtScreenState extends State<EditDebtScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _objetController;
  late TextEditingController _montantController;

  @override
  void initState() {
    super.initState();
    _objetController = TextEditingController(text: widget.dette.objet);
    _montantController = TextEditingController(text: widget.dette.montant.toString());
  }

  @override
  void dispose() {
    _objetController.dispose();
    _montantController.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      widget.dette.objet = _objetController.text;
      widget.dette.montant = int.parse(_montantController.text);
      widget.dette.save(); // Met à jour Hive
      widget.onUpdate();   // Callback pour refresh UI

      Navigator.pop(context); // Ferme l’écran
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Dette modifiée avec succès")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text("Modifier dette", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFFCE00B6),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min, // la colonne prend juste la taille du contenu
              mainAxisAlignment: MainAxisAlignment.center, // centre verticalement
              crossAxisAlignment: CrossAxisAlignment.center, // centre horizontalement
              children: [
                TextFormField(
                  controller: _objetController,
                  decoration: const InputDecoration(labelText: "Objet"),
                  validator: (value) => value!.isEmpty ? "Entrez l'objet" : null,
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: _montantController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Montant"),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Entrez le montant";
                    }
                    if (int.tryParse(value) == null) {
                      return "Montant invalide";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFCE00B6),
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Modifier",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
);
  }
}
