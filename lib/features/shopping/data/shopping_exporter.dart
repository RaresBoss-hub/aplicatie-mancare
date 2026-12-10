import 'dart:typed_data';

import 'package:masamea/core/constants/lidl_aisles.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class ShoppingExporter {
  /// Formatează lista ca text curat pentru WhatsApp / iMessage (organizat pe raioane Lidl).
  static String formatAsPlainText({
    required List<ShoppingItem> items,
    required DateTime weekStart,
    String? customTitle,
    bool includeChecked = false,
  }) {
    final active = items.where((i) => !(i.isPantryStaple && i.haveAtHome));
    final visible =
        (includeChecked ? active : active.where((i) => !i.isChecked)).toList();
    final grouped = <LidlAisle, List<ShoppingItem>>{};
    for (final item in visible) {
      final aisle = LidlAisle.fromKey(item.lidlAisle);
      grouped.putIfAbsent(aisle, () => []).add(item);
    }

    final sortedAisles = grouped.keys.toList()
      ..sort((a, b) => a.order.compareTo(b.order));

    final buf = StringBuffer();
    buf.writeln(
      customTitle ?? '🛒 Listă Lidl (${formatWeekRangeRo(weekStart)})',
    );
    buf.writeln();

    if (sortedAisles.isEmpty) {
      buf.writeln('Toate produsele au fost bifate!');
      return buf.toString();
    }

    double totalEst = 0;
    var hasPrices = false;

    for (final aisle in sortedAisles) {
      buf.writeln('▸ ${aisle.label.toUpperCase()}');
      for (final item in grouped[aisle]!) {
        final box = item.isChecked ? '[x]' : '[ ]';
        final qty = UnitsCatalog.formatQuantity(item.quantity, item.unit);
        final priceStr = item.estimatedPrice != null
            ? (item.isPriceConfirmed
                ? ' (${item.estimatedPrice!.toStringAsFixed(2)} lei)'
                : ' (~${item.estimatedPrice!.toStringAsFixed(2)} lei est.)')
            : '';
        if (item.estimatedPrice != null) {
          totalEst += item.estimatedPrice!;
          hasPrices = true;
        }
        buf.writeln('  $box ${item.name} — $qty$priceStr');
      }
      buf.writeln();
    }

    if (hasPrices) {
      buf.writeln('Total estimat: ${totalEst.toStringAsFixed(2)} lei');
    }
    return buf.toString().trim();
  }

  /// Generează un PDF curat, complet offline, organizat pe raioanele Lidl cu căsuțe de bifat.
  static Future<Uint8List> buildPdfBytes({
    required List<ShoppingItem> items,
    required DateTime weekStart,
    double? weeklyBudgetRon,
    String? customTitle,
  }) async {
    final activeItems =
        items.where((i) => !(i.isPantryStaple && i.haveAtHome)).toList();
    final doc = pw.Document();
    final grouped = <LidlAisle, List<ShoppingItem>>{};
    for (final item in activeItems) {
      final aisle = LidlAisle.fromKey(item.lidlAisle);
      grouped.putIfAbsent(aisle, () => []).add(item);
    }
    final sortedAisles = grouped.keys.toList()
      ..sort((a, b) => a.order.compareTo(b.order));

    final totalEst = activeItems.fold<double>(
      0,
      (sum, i) => sum + (i.estimatedPrice ?? 0),
    );

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(28),
        build: (ctx) => [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    _pdfSafe(
                      customTitle ??
                          'Lista de cumparaturi Lidl (${formatWeekRangeRo(weekStart)})',
                    ),
                    style: pw.TextStyle(
                      fontSize: 18,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColor.fromHex('#2D7A4F'),
                    ),
                  ),
                  pw.SizedBox(height: 4),
                  pw.Text(
                    _pdfSafe('Generata cu MasaMea • ${activeItems.length} produse'),
                    style: const pw.TextStyle(
                      fontSize: 10,
                      color: PdfColors.grey700,
                    ),
                  ),
                ],
              ),
              if (totalEst > 0)
                pw.Container(
                  padding: const pw.EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColor.fromHex('#2D7A4F')),
                    borderRadius: pw.BorderRadius.circular(6),
                  ),
                  child: pw.Text(
                    _pdfSafe(
                      'Total estimat: ${totalEst.toStringAsFixed(2)} lei'
                      '${weeklyBudgetRon != null ? ' / ${weeklyBudgetRon.round()} lei' : ''}',
                    ),
                    style: pw.TextStyle(
                      fontSize: 11,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          pw.SizedBox(height: 16),
          ...sortedAisles.expand((aisle) {
            final aisleItems = grouped[aisle]!;
            return [
              pw.Container(
                width: double.infinity,
                padding:
                    const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                color: PdfColor.fromHex('#F2ECE2'),
                child: pw.Text(
                  _pdfSafe('${aisle.order}. ${aisle.label}'),
                  style: pw.TextStyle(
                    fontSize: 12,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColor.fromHex('#1F5A39'),
                  ),
                ),
              ),
              pw.SizedBox(height: 6),
              ...aisleItems.map((item) {
                final qty = UnitsCatalog.formatQuantity(item.quantity, item.unit)
                    .replaceAll('½', '1/2')
                    .replaceAll('¼', '1/4')
                    .replaceAll('¾', '3/4');
                return pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(
                    vertical: 3,
                    horizontal: 6,
                  ),
                  child: pw.Row(
                    children: [
                      pw.Container(
                        width: 11,
                        height: 11,
                        decoration: pw.BoxDecoration(
                          border: pw.Border.all(color: PdfColors.grey700),
                          color: item.isChecked
                              ? PdfColor.fromHex('#2D7A4F')
                              : null,
                        ),
                      ),
                      pw.SizedBox(width: 8),
                      pw.Expanded(
                        child: pw.Text(
                          _pdfSafe(item.name),
                          style: pw.TextStyle(
                            fontSize: 11,
                            decoration: item.isChecked
                                ? pw.TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                      ),
                      pw.Text(
                        _pdfSafe(qty),
                        style: pw.TextStyle(
                          fontSize: 11,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      if (item.estimatedPrice != null) ...[
                        pw.SizedBox(width: 12),
                        pw.Text(
                          '${item.estimatedPrice!.toStringAsFixed(2)} lei',
                          style: const pw.TextStyle(
                            fontSize: 10,
                            color: PdfColors.grey700,
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              }),
              pw.SizedBox(height: 10),
            ];
          }),
        ],
      ),
    );

    return doc.save();
  }

  /// Helvetica integrată din PDF nu suportă glifele ăâîșț fără font extern;
  /// transliterăm curat pentru PDF 100% offline, lizibil pe orice viewer.
  static String _pdfSafe(String text) {
    const map = {
      'ă': 'a',
      'Ă': 'A',
      'â': 'a',
      'Â': 'A',
      'î': 'i',
      'Î': 'I',
      'ș': 's',
      'Ș': 'S',
      'ş': 's',
      'Ş': 'S',
      'ț': 't',
      'Ț': 'T',
      'ţ': 't',
      'Ţ': 'T',
      '–': '-',
      '—': '-',
      '•': '-',
      '„': '"',
      '”': '"',
    };
    final out = StringBuffer();
    for (var i = 0; i < text.length; i++) {
      final ch = text[i];
      out.write(map[ch] ?? ch);
    }
    return out.toString();
  }
}
