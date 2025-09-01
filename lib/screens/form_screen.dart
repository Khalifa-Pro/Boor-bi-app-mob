import 'package:flutter/material.dart';
import 'package:Boor_bi/models/dette.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class AddDebtScreen extends StatefulWidget {
  final Function(Dette) onAdd;

  const AddDebtScreen({super.key, required this.onAdd});

  @override
  State<AddDebtScreen> createState() => _AddDebtScreenState();
}

class _AddDebtScreenState extends State<AddDebtScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _objetController = TextEditingController();
  final TextEditingController _montantController = TextEditingController();
  DateTime? _selectedDate;
  bool _etat = false;

  void _save() {
    if (_formKey.currentState!.validate()) {
      final newDette = Dette(
        objet: _objetController.text,
        montant: int.parse(_montantController.text),
        date: _selectedDate != null
            ? "${_selectedDate!.day}-${_selectedDate!.month}-${_selectedDate!.year}"
            : DateFormat('dd/MM').format(DateTime.now()),
        etat: _etat,
      );
      widget.onAdd(newDette);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xFFCE00B6),
        title: const Text("Nouvelle dette", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min, // <-- pour que la colonne prenne juste la taille du contenu
              mainAxisAlignment: MainAxisAlignment.center, // <-- centre verticalement
              crossAxisAlignment: CrossAxisAlignment.center, // <-- centre horizontalement
              children: [
                TextFormField(
                  controller: _objetController,
                  decoration: const InputDecoration(labelText: "Objet"),
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(25), // max 25 caractères
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Entrez l'objet";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: _montantController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly, // seulement des chiffres
                    LengthLimitingTextInputFormatter(10), // max 10 chiffres
                  ],
                  decoration: const InputDecoration(labelText: "Montant"),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Entrez le montant";
                    }
                    if (int.tryParse(value) == null) {
                      return "Entrez un nombre valide";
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
                    "Enregistrer",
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
