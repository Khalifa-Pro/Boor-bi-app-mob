import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:AmNa/models/dette.dart';

class EditDebtModal extends StatefulWidget {
  final Dette dette;
  final VoidCallback onUpdate;

  const EditDebtModal({
    super.key,
    required this.dette,
    required this.onUpdate,
  });

  @override
  State<EditDebtModal> createState() => _EditDebtModalState();
}

class _EditDebtModalState extends State<EditDebtModal> {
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
      widget.dette.save();
      widget.onUpdate(); // callback vers la table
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
              "Modification",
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
                  return "Montant invalide";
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
                "Modifier",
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
