import 'dart:io';

import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../core/constants/app_constants.dart';
import '../../models/batch_material.dart';
import '../../models/batch_output.dart';
import '../../models/compost_batch.dart';
import '../../models/compost_recipe.dart';

class ExportService {
  static Future<String> exportCsv({
    required List<CompostBatch> batches,
    required Map<int, List<BatchMaterial>> materialsByBatch,
    required Map<int, BatchOutput> outputsByBatch,
    required List<CompostRecipe> recipes,
  }) async {
    final recipesById = {
      for (final recipe in recipes)
        if (recipe.id != null) recipe.id!: recipe,
    };

    final buffer = StringBuffer();
    buffer.writeln(
      'Batch Name,Recipe,Method,Start Date,Current Phase,Raw Quantity,Final Output,Efficiency (%)',
    );

    for (final batch in batches) {
      final batchId = batch.id ?? 0;
      final recipeName = recipesById[batch.recipeId]?.recipeName ?? '-';
      final rawQty =
          materialsByBatch[batchId]?.fold<double>(
            0,
            (sum, item) => sum + item.quantity,
          ) ??
          0;
      final output = outputsByBatch[batchId]?.finalCompostQty ?? 0;
      final efficiency = rawQty == 0 ? 0 : (output / rawQty) * 100;
      buffer.writeln(
        '"${batch.batchName}","$recipeName","${batch.method}","${batch.startDate.toIso8601String()}","${batch.currentPhase}",${rawQty.toStringAsFixed(1)},${output.toStringAsFixed(1)},${efficiency.toStringAsFixed(1)}',
      );
    }

    final directory = await getApplicationDocumentsDirectory();
    final filePath = path.join(
      directory.path,
      'compost_timer_report_${DateTime.now().millisecondsSinceEpoch}.csv',
    );
    final file = File(filePath);
    await file.writeAsString(buffer.toString());
    return filePath;
  }

  static Future<String> exportPdf({
    required List<CompostBatch> batches,
    required Map<int, List<BatchMaterial>> materialsByBatch,
    required Map<int, BatchOutput> outputsByBatch,
    required List<CompostRecipe> recipes,
  }) async {
    final document = pw.Document();
    final recipesById = {
      for (final recipe in recipes)
        if (recipe.id != null) recipe.id!: recipe,
    };

    document.addPage(
      pw.MultiPage(
        pageTheme: const pw.PageTheme(margin: pw.EdgeInsets.all(28)),
        build: (context) {
          return [
            pw.Text(
              AppConstants.appName,
              style: pw.TextStyle(
                fontSize: 22,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.green800,
              ),
            ),
            pw.SizedBox(height: 8),
            pw.Text(
              'Compost report generated on ${DateTime.now().toIso8601String()}',
              style: const pw.TextStyle(fontSize: 11),
            ),
            pw.SizedBox(height: 18),
            pw.TableHelper.fromTextArray(
              headers: const [
                'Batch',
                'Recipe',
                'Method',
                'Raw Qty',
                'Final Qty',
                'Efficiency',
              ],
              data: [
                for (final batch in batches)
                  [
                    batch.batchName,
                    recipesById[batch.recipeId]?.recipeName ?? '-',
                    batch.method,
                    AppConstants.formatNumber(
                      materialsByBatch[batch.id ?? 0]?.fold<double>(
                            0,
                            (sum, item) => sum + item.quantity,
                          ) ??
                          0,
                    ),
                    AppConstants.formatNumber(
                      outputsByBatch[batch.id ?? 0]?.finalCompostQty ?? 0,
                    ),
                    '${AppConstants.formatNumber(_efficiency(rawQty: materialsByBatch[batch.id ?? 0]?.fold<double>(0, (sum, item) => sum + item.quantity) ?? 0, finalQty: outputsByBatch[batch.id ?? 0]?.finalCompostQty ?? 0))}%',
                  ],
              ],
              cellStyle: const pw.TextStyle(fontSize: 10),
              headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.white,
              ),
              headerDecoration: const pw.BoxDecoration(
                color: PdfColors.green700,
              ),
            ),
          ];
        },
      ),
    );

    final directory = await getApplicationDocumentsDirectory();
    final filePath = path.join(
      directory.path,
      'compost_timer_report_${DateTime.now().millisecondsSinceEpoch}.pdf',
    );
    final file = File(filePath);
    await file.writeAsBytes(await document.save());
    return filePath;
  }

  static double _efficiency({
    required double rawQty,
    required double finalQty,
  }) {
    if (rawQty == 0) {
      return 0;
    }
    return (finalQty / rawQty) * 100;
  }
}
