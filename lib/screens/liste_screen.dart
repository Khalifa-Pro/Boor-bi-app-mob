import 'package:AmNa/screens/export_pdf.dart';
import 'package:AmNa/screens/formModal.dart';
import 'package:AmNa/screens/formModifModal.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:AmNa/models/dette.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Box<Dette> detteBox;

  bool isHidden = false; 

  @override
  void initState() {
    super.initState();
    detteBox = Hive.box<Dette>('dettes');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xFF6506ED),
        title: const Text("Comptabilité", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: ValueListenableBuilder(
        valueListenable: detteBox.listenable(),
        builder: (context, Box<Dette> box, _) {
          final dettes = box.values.toList();

          int total = dettes.fold(0, (sum, dette) {
            return dette.etat ? sum : sum + dette.montant;
          });

          return Column(
            children: [
              // TOTAL
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF6506ED),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    // Bouton pour afficher/masquer le montant
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isHidden = !isHidden;
                        });
                      },
                      child: Icon(
                        isHidden ? Icons.visibility : Icons.visibility_off,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),

                    const SizedBox(width: 2),

                    // Montant affiché ou masqué
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        isHidden
                            ? "${NumberFormat('#,##0', 'en_US').format(total).replaceAll(',', '.')} FCFA"
                            : "••••••••••••••••",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 20),
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.picture_as_pdf, color: Colors.white),
                  label: const Text(
                    "Télécharger en PDF",
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF6506ED),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    final dettes = detteBox.values.toList();

                    if (dettes.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Aucune donnée à exporter")),
                      );
                      return;
                    }

                    PdfService.exportDettesPdf(dettes);
                  },
                ),
              ),

              // TABLEAU
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(13),
                  child: SingleChildScrollView(
                    child: DataTableTheme(
                      data: DataTableThemeData(
                        dataTextStyle: const TextStyle(fontSize: 13),
                        headingTextStyle: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      child: PaginatedDataTable(
                        rowsPerPage: 10,
                        columnSpacing: 18,
                        columns: const [
                          DataColumn(label: Text("Objet")),
                          DataColumn(label: Text("Montant (FCFA)")),
                          DataColumn(label: Text("Date")),
                          DataColumn(label: Text("État")),
                          DataColumn(label: Text("Actions")),
                        ],
                        source: DetteDataSource(dettes, context, detteBox),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF6506ED),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              content: AddDebtModal(onAdd: (newDette) {
                detteBox.add(newDette);
                Navigator.pop(context);
              }),
            ),
          );
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class DetteDataSource extends DataTableSource {
  final List<Dette> dettes;
  final BuildContext context;
  final Box<Dette> box;

  DetteDataSource(this.dettes, this.context, this.box);

  @override
  DataRow? getRow(int index) {
    if (index >= dettes.length) return null;
    final dette = dettes[index];
    return DataRow(
      cells: [
        DataCell(Text(dette.objet)),
        DataCell(Text("${NumberFormat('#,##0', 'en_US').format(dette.montant).replaceAll(',', '.')}")),
        DataCell(Text(dette.date)),
        DataCell(
          Transform.scale(
            scale: 0.6,
            child: Checkbox(
              value: dette.etat,
              onChanged: (val) {
                dette.etat = val!;
                dette.save();
              },
            ),
          ),
        ),
        DataCell(
          PopupMenuButton<int>(
            icon: const Icon(Icons.more_vert, color: Colors.black, size: 20),
            onSelected: (value) {
              if (value == 1) {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                  ),
                  builder: (context) {
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom,
                      ),
                      child: EditDebtModal(
                        dette: dette,
                        onUpdate: () {
                          notifyListeners();
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Modification réussie")),
                          );
                        },
                      ),
                    );
                  },
                );
              } else if (value == 2) {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text("Confirmation"),
                    content: const Text("Veux-tu vraiment supprimer ?"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text("Annuler", style: TextStyle(color: Colors.black)),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 210, 14, 0),
                        ),
                        onPressed: () {
                          dette.delete();
                          Navigator.of(ctx).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Suppression réussie")),
                          );
                        },
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                    ],
                  ),
                );
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem<int>(
                value: 1,
                child: Icon(Icons.edit, color: Colors.blue),
              ),
              PopupMenuItem<int>(
                value: 2,
                child: Icon(Icons.delete, color: Color.fromARGB(255, 210, 14, 0)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => dettes.length;

  @override
  int get selectedRowCount => 0;
}
