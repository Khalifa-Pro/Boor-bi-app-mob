import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';
import 'package:AmNa/models/dette.dart';

class AddDebtModal extends StatefulWidget {
  final Function(Dette) onAdd;

  const AddDebtModal({super.key, required this.onAdd});

  @override
  State<AddDebtModal> createState() => _AddDebtModalState();
}

class _AddDebtModalState extends State<AddDebtModal> {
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
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "Nouveau",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _objetController,
              decoration: const InputDecoration(labelText: "Objet"),
              inputFormatters: [
                LengthLimitingTextInputFormatter(25),
              ],
              validator: (value) =>
                  (value == null || value.isEmpty) ? "Entrez l'objet" : null,
            ),
            const SizedBox(height: 15),
            TextFormField(
              controller: _montantController,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
              decoration: const InputDecoration(labelText: "Montant"),
              validator: (value) {
                if (value == null || value.isEmpty) return "Entrez le montant";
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
                backgroundColor: Color(0xFF6506ED),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Enregistrer",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
