import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class ReportPdfExporter {
  ReportPdfExporter._();

  static Future<void> shareTextReport({
    required String title,
    required String body,
    String? fileName,
  }) async {
    final bytes = await buildTextReportBytes(title: title, body: body);
    final safeName = _sanitizeFileName(fileName ?? title);
    await Printing.sharePdf(
      bytes: Uint8List.fromList(bytes),
      filename: '$safeName.pdf',
    );
  }

  static Future<void> shareTableReport({
    required String title,
    required List<String> headers,
    required List<List<String>> rows,
    List<String>? summaryLines,
    String? fileName,
  }) async {
    final bytes = await buildTableReportBytes(
      title: title,
      headers: headers,
      rows: rows,
      summaryLines: summaryLines,
    );
    final safeName = _sanitizeFileName(fileName ?? title);
    await Printing.sharePdf(
      bytes: Uint8List.fromList(bytes),
      filename: '$safeName.pdf',
    );
  }

  static Future<List<int>> buildTextReportBytes({
    required String title,
    required String body,
  }) async {
    final fonts = await _loadFonts();
    final doc = pw.Document();

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        textDirection: pw.TextDirection.rtl,
        theme: pw.ThemeData.withFont(base: fonts.regular, bold: fonts.bold),
        margin: const pw.EdgeInsets.all(32),
        build: (context) => [
          pw.Text(
            title,
            style: pw.TextStyle(font: fonts.bold, fontSize: 18),
            textAlign: pw.TextAlign.center,
          ),
          pw.SizedBox(height: 8),
          pw.Divider(),
          pw.SizedBox(height: 12),
          pw.Text(
            body.trim(),
            style: pw.TextStyle(font: fonts.regular, fontSize: 11, height: 1.5),
            textAlign: pw.TextAlign.right,
          ),
        ],
      ),
    );

    return doc.save();
  }

  static Future<List<int>> buildTableReportBytes({
    required String title,
    required List<String> headers,
    required List<List<String>> rows,
    List<String>? summaryLines,
  }) async {
    final fonts = await _loadFonts();
    final doc = pw.Document();

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        textDirection: pw.TextDirection.rtl,
        theme: pw.ThemeData.withFont(base: fonts.regular, bold: fonts.bold),
        margin: const pw.EdgeInsets.all(28),
        build: (context) => [
          pw.Text(
            title,
            style: pw.TextStyle(font: fonts.bold, fontSize: 18),
            textAlign: pw.TextAlign.center,
          ),
          pw.SizedBox(height: 8),
          pw.Divider(),
          if (summaryLines != null && summaryLines.isNotEmpty) ...[
            pw.SizedBox(height: 8),
            ...summaryLines.map(
              (line) => pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 4),
                child: pw.Text(
                  line,
                  style: pw.TextStyle(font: fonts.regular, fontSize: 11),
                  textAlign: pw.TextAlign.right,
                ),
              ),
            ),
            pw.SizedBox(height: 8),
          ],
          pw.TableHelper.fromTextArray(
            headers: headers,
            data: rows,
            headerStyle: pw.TextStyle(font: fonts.bold, fontSize: 10),
            cellStyle: pw.TextStyle(font: fonts.regular, fontSize: 9),
            headerDecoration: const pw.BoxDecoration(
              color: PdfColor.fromInt(0xFFE6F6FC),
            ),
            cellAlignment: pw.Alignment.centerRight,
            headerAlignment: pw.Alignment.centerRight,
            border: pw.TableBorder.all(
              color: const PdfColor.fromInt(0xFFE0E0E0),
              width: 0.5,
            ),
            cellPadding: const pw.EdgeInsets.symmetric(
              horizontal: 6,
              vertical: 5,
            ),
          ),
        ],
      ),
    );

    return doc.save();
  }

  static Future<({pw.Font regular, pw.Font bold})> _loadFonts() async {
    final regular = await PdfGoogleFonts.notoNaskhArabicRegular();
    final bold = await PdfGoogleFonts.notoNaskhArabicBold();
    return (regular: regular, bold: bold);
  }

  static String _sanitizeFileName(String value) {
    final cleaned = value
        .replaceAll(RegExp(r'[\\/:*?"<>|]'), '_')
        .replaceAll(RegExp(r'\s+'), '_')
        .trim();
    if (cleaned.isEmpty) return 'report';
    return cleaned.length > 60 ? cleaned.substring(0, 60) : cleaned;
  }
}
