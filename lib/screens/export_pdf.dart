import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class PdfService {
  static Future<void> exportDettesPdf(List<dynamic> dettes) async {
    final pdf = pw.Document();

    final numberFormat = NumberFormat('#,##0', 'en_US');

    // Date d’exportation
    final exportDate = DateFormat('dd/MM/yyyy à HH:mm').format(DateTime.now());

    pdf.addPage(
      pw.MultiPage(
        margin: const pw.EdgeInsets.all(25),
        pageFormat: PdfPageFormat.a4,

        // ************** EN-TÊTE **************
        header: (pw.Context context) {
          return pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                "Liste des recensements",
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.Text(
                "Téléchargé le : $exportDate",
                style: const pw.TextStyle(fontSize: 10),
              ),
            ],
          );
        },

        // ************** PIED DE PAGE **************
        footer: (pw.Context context) {
          return pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                "AmNa - ODS",
                style: pw.TextStyle(
                  fontSize: 12,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.grey700,
                ),
              ),
              pw.Text(
                "Page ${context.pageNumber} / ${context.pagesCount}",
                style: const pw.TextStyle(fontSize: 10),
              ),
            ],
          );
        },

        build: (pw.Context context) {
          return [
            pw.SizedBox(height: 20),

            // ************** TITRE CENTRAL **************
            pw.Center(
              child: pw.Text(
                "Liste complète des recensements",
                style: pw.TextStyle(
                  fontSize: 25,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColor.fromInt(0xFF282828),
                ),
              ),
            ),

            pw.SizedBox(height: 25),

            // ************** TABLEAU **************
            pw.Table.fromTextArray(
              border: pw.TableBorder.all(color: PdfColors.black, width: 1),
              headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.white,
              ),
              headerDecoration: const pw.BoxDecoration(color: PdfColors.black),
              headers: ["Objet", "Montant", "Date"],
              cellHeight: 30,
              cellAlignments: {
                0: pw.Alignment.centerLeft,
                1: pw.Alignment.centerRight,
                2: pw.Alignment.center,
              },
              data: dettes.map((d) {
                return [
                  d.objet,
                  numberFormat.format(d.montant).replaceAll(',', '.'),
                  d.date,
                ];
              }).toList(),
            ),

            pw.SizedBox(height: 30),

            // ************** TOTAL GLOBAL **************
            pw.Align(
              alignment: pw.Alignment.centerRight,
              child: pw.Text(
                "Somme Totale : "
                "${numberFormat.format(dettes.fold(0.0, (sum, d) => sum + d.montant)).replaceAll(',', '.')} FCFA",
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
          ];
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }
}
