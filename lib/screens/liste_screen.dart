import 'package:Boor_bi/screens/formupdate_screen.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:Boor_bi/models/dette.dart';
import 'form_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Box<Dette> detteBox;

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
        backgroundColor: const Color(0xFFCE00B6),
        title: const Text("Dettes", style: TextStyle(color: Colors.white)),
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
              // Total
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(185, 206, 0, 182),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 6),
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
                        "$total FCFA",
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Tableau paginé avec scroll
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: SingleChildScrollView(
                    child: DataTableTheme(
                      data: DataTableThemeData(
                        dataTextStyle: const TextStyle(
                          fontSize: 10,
                        ), // Texte dans les cellules
                        headingTextStyle: const TextStyle(
                          // Texte dans l’entête
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      child: PaginatedDataTable(
                        header: const Text("Liste des dettes"),
                        rowsPerPage: 5,
                        columnSpacing: 10,
                        columns: const [
                          DataColumn(label: Text("Objet")),
                          DataColumn(label: Text("Montant")),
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
        backgroundColor: const Color(0xFFCE00B6),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddDebtScreen(
                onAdd: (newDette) {
                  detteBox.add(newDette);
                },
              ),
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
        DataCell(Text("${dette.montant}")),
        DataCell(Text(dette.date)),
        DataCell(
          Transform.scale(
            scale: 0.6, // 1.0 = taille normale, 1.5 = 50% plus grand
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
                // Modifier
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditDebtScreen(
                      dette: dette,
                      onUpdate: () {
                        notifyListeners(); // rafraîchit la table
                      },
                    ),
                  ),
                );
              } else if (value == 2) {
                // Supprimer
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text("Confirmation"),
                    content: const Text("Veux-tu vraiment supprimer ?"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text(
                          "Annuler",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            210,
                            14,
                            0,
                          ),
                        ),
                        onPressed: () {
                          dette.delete();
                          Navigator.of(ctx).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Suppression réussie"),
                            ),
                          );
                        },
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                    ],
                  ),
                );
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem<int>(
                value: 1,
                child: Icon(Icons.edit, color: Colors.blue),
              ),
              const PopupMenuItem<int>(
                value: 2,
                child: Icon(
                  Icons.delete,
                  color: Color.fromARGB(255, 210, 14, 0),
                ),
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
