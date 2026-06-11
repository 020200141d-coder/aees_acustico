import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class CotizacionPdfService {
  static final _fmt = NumberFormat('#,##0.00', 'es_PE');
  static final _fmtFecha = DateFormat('dd/MM/yyyy', 'es_PE');

  static Future<void> generarYCompartir({
    required String clienteNombre,
    required String clienteTel,
    required String clienteEmail,
    required List<Map<String, dynamic>> items,
    required DateTime fechaInicio,
    required DateTime fechaFin,
    required double total,
    String? nota,
    String? numeroCotizacion,
  }) async {
    final pdf = pw.Document();
    final dias = fechaFin.difference(fechaInicio).inDays + 1;
    final subtotal = total;
    final igv = subtotal * 0.18;
    final totalConIgv = subtotal + igv;
    final numCot = numeroCotizacion ?? 'COT-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

    // Intentar cargar logo
    pw.MemoryImage? logoImg;
    try {
      final data = await rootBundle.load('assets/logo/aeess.jpg');
      logoImg = pw.MemoryImage(data.buffer.asUint8List());
    } catch (_) {}

    final white70 = PdfColor(1, 1, 1, 0.7);
    final navy = PdfColor.fromHex('#0D1B2A');

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (ctx) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            // ── ENCABEZADO
            pw.Container(
              padding: const pw.EdgeInsets.all(20),
              decoration: pw.BoxDecoration(
                color: navy,
                borderRadius: pw.BorderRadius.circular(12),
              ),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      if (logoImg != null)
                        pw.Image(logoImg, width: 60, height: 60),
                      pw.SizedBox(height: 8),
                      pw.Text('AeeS Acústico',
                          style: pw.TextStyle(
                              color: PdfColor.fromHex('#F5A623'),
                              fontSize: 20,
                              fontWeight: pw.FontWeight.bold)),
                      pw.Text(
                        'Soluciones Acústicas, Eléctricas y Electrónicas',
                        style: pw.TextStyle(
                            color: white70, fontSize: 9),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text('WhatsApp: +51 999 999 999',
                          style: pw.TextStyle(
                              color: white70, fontSize: 8)),
                      pw.Text('contacto@aeesacustico.com',
                          style: pw.TextStyle(
                              color: white70, fontSize: 8)),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text('COTIZACIÓN',
                          style: pw.TextStyle(
                              color: PdfColor.fromHex('#F5A623'),
                              fontSize: 22,
                              fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 4),
                      pw.Text(numCot,
                          style: pw.TextStyle(
                              color: PdfColors.white, fontSize: 12)),
                      pw.Text(
                        'Fecha: ${_fmtFecha.format(DateTime.now())}',
                        style: pw.TextStyle(
                            color: white70, fontSize: 9),
                      ),
                      pw.SizedBox(height: 8),
                      pw.Container(
                        padding: const pw.EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        decoration: pw.BoxDecoration(
                          color: PdfColor.fromHex('#F5A623'),
                          borderRadius: pw.BorderRadius.circular(20),
                        ),
                        child: pw.Text('VÁLIDA 7 DÍAS',
                            style: pw.TextStyle(
                                color: navy,
                                fontSize: 9,
                                fontWeight: pw.FontWeight.bold)),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            pw.SizedBox(height: 20),

            // ── DATOS DEL CLIENTE
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Expanded(
                  child: pw.Container(
                    padding: const pw.EdgeInsets.all(14),
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(
                          color: PdfColor.fromHex('#E5E7EB')),
                      borderRadius: pw.BorderRadius.circular(8),
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text('CLIENTE',
                            style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.grey600,
                                fontWeight: pw.FontWeight.bold)),
                        pw.SizedBox(height: 4),
                        pw.Text(clienteNombre,
                            style: pw.TextStyle(
                                fontSize: 13,
                                fontWeight: pw.FontWeight.bold)),
                        if (clienteTel.isNotEmpty)
                          pw.Text('Tel: $clienteTel',
                              style: const pw.TextStyle(fontSize: 9)),
                        if (clienteEmail.isNotEmpty)
                          pw.Text('Email: $clienteEmail',
                              style: const pw.TextStyle(fontSize: 9)),
                      ],
                    ),
                  ),
                ),
                pw.SizedBox(width: 12),
                pw.Container(
                  padding: const pw.EdgeInsets.all(14),
                  decoration: pw.BoxDecoration(
                    color: PdfColor.fromHex('#FFF8EC'),
                    border: pw.Border.all(
                        color: PdfColor.fromHex('#F5A623'), width: 1),
                    borderRadius: pw.BorderRadius.circular(8),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text('PERÍODO DE RENTA',
                          style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.grey600,
                              fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 4),
                      pw.Text(_fmtFecha.format(fechaInicio),
                          style: pw.TextStyle(
                              fontSize: 12,
                              fontWeight: pw.FontWeight.bold)),
                      pw.Text('al ${_fmtFecha.format(fechaFin)}',
                          style: pw.TextStyle(
                              fontSize: 12,
                              fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 4),
                      pw.Text('$dias día${dias != 1 ? 's' : ''}',
                          style: pw.TextStyle(
                              fontSize: 10,
                              color: PdfColor.fromHex('#F5A623'),
                              fontWeight: pw.FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),

            pw.SizedBox(height: 20),

            // ── TABLA DE EQUIPOS
            pw.Text('DETALLE DE EQUIPOS Y SERVICIOS',
                style: pw.TextStyle(
                    fontSize: 10,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.grey700)),
            pw.SizedBox(height: 8),

            pw.Table(
              border: pw.TableBorder(
                bottom: pw.BorderSide(
                    color: PdfColor.fromHex('#E5E7EB'), width: 0.5),
                horizontalInside: pw.BorderSide(
                    color: PdfColor.fromHex('#F3F4F6'), width: 0.3),
              ),
              columnWidths: {
                0: const pw.FlexColumnWidth(4),
                1: const pw.FixedColumnWidth(50),
                2: const pw.FixedColumnWidth(60),
                3: const pw.FixedColumnWidth(60),
                4: const pw.FixedColumnWidth(75),
              },
              children: [
                // Header
                pw.TableRow(
                  decoration: pw.BoxDecoration(color: navy),
                  children: [
                    _cell('DESCRIPCIÓN', header: true, color: PdfColors.white),
                    _cell('CANT.', header: true, color: PdfColors.white,
                        align: pw.TextAlign.center),
                    _cell('DÍAS', header: true, color: PdfColors.white,
                        align: pw.TextAlign.center),
                    _cell('P/DÍA', header: true, color: PdfColors.white,
                        align: pw.TextAlign.right),
                    _cell('SUBTOTAL', header: true, color: PdfColors.white,
                        align: pw.TextAlign.right),
                  ],
                ),
                // Items
                ...items.asMap().entries.map((e) {
                  final i = e.key;
                  final item = e.value;
                  final nombre = item['nombre'] ?? '';
                  final cant = ((item['cantidad'] ?? 1) as Object).toString();
                  final cantVal = double.tryParse(cant) ?? 1.0;
                  final precio = ((item['precioPorDia'] ?? 0.0) as Object).toString();
                  final precioVal = double.tryParse(precio) ?? 0.0;
                  final sub = cantVal * precioVal * dias;
                  final bg = i.iseven
                      ? PdfColors.white
                      : PdfColor.fromHex('#F9FAFB');
                  return pw.TableRow(
                    decoration: pw.BoxDecoration(color: bg),
                    children: [
                      _cell(nombre),
                      _cell('${cantVal.toInt()}', align: pw.TextAlign.center),
                      _cell('$dias', align: pw.TextAlign.center),
                      _cell('S/. ${_fmt.format(precioVal)}',
                          align: pw.TextAlign.right),
                      _cell('S/. ${_fmt.format(sub)}',
                          bold: true, align: pw.TextAlign.right),
                    ],
                  );
                }),
              ],
            ),

            pw.SizedBox(height: 16),

            // ── TOTALES
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.end,
              children: [
                pw.Container(
                  width: 220,
                  child: pw.Column(
                    children: [
                      _totalRow('Subtotal (sin IGV)', subtotal),
                      _totalRow('IGV (18%)', igv),
                      pw.Divider(color: PdfColor.fromHex('#E5E7EB')),
                      _totalRow('TOTAL GENERAL', totalConIgv,
                          highlight: true),
                      pw.SizedBox(height: 8),
                      pw.Container(
                        padding: const pw.EdgeInsets.all(10),
                        decoration: pw.BoxDecoration(
                          color: PdfColor.fromHex('#FFF8EC'),
                          borderRadius: pw.BorderRadius.circular(8),
                          border: pw.Border.all(
                              color: PdfColor.fromHex('#F5A623'), width: 0.5),
                        ),
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text('ADELANTO 50%',
                                style: pw.TextStyle(
                                    fontSize: 8,
                                    fontWeight: pw.FontWeight.bold,
                                    color: PdfColor.fromHex('#F5A623'))),
                            pw.Text(
                              'S/. ${_fmt.format(totalConIgv * 0.5)}',
                              style: pw.TextStyle(
                                  fontSize: 16,
                                  fontWeight: pw.FontWeight.bold,
                                  color: PdfColor.fromHex('#F5A623')),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            pw.SizedBox(height: 16),

            // ── NOTA
            if (nota != null && nota.isNotEmpty) ...[
              pw.Container(
                padding: const pw.EdgeInsets.all(10),
                decoration: pw.BoxDecoration(
                  color: PdfColor.fromHex('#F0F9FF'),
                  borderRadius: pw.BorderRadius.circular(8),
                  border: pw.Border.all(
                      color: PdfColor.fromHex('#BAE6FD'), width: 0.5),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text('NOTA DEL EVENTO:',
                        style: pw.TextStyle(
                            fontSize: 8, fontWeight: pw.FontWeight.bold)),
                    pw.SizedBox(height: 4),
                    pw.Text(nota,
                        style: const pw.TextStyle(fontSize: 9)),
                  ],
                ),
              ),
              pw.SizedBox(height: 12),
            ],

            // ── TÉRMINOS
            pw.Container(
              padding: const pw.EdgeInsets.all(12),
              decoration: pw.BoxDecoration(
                color: PdfColor.fromHex('#F9FAFB'),
                borderRadius: pw.BorderRadius.circular(8),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('TÉRMINOS Y CONDICIONES',
                      style: pw.TextStyle(
                          fontSize: 8,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.grey700)),
                  pw.SizedBox(height: 6),
                  _termino('El 50% del total debe cancelarse para confirmar la reserva.'),
                  _termino('El 50% restante debe pagarse el día de entrega del equipo.'),
                  _termino('El cliente es responsable del equipo durante el período de renta.'),
                  _termino('Daños o pérdidas serán cobrados según valor de reposición.'),
                  _termino('La devolución fuera de plazo genera cargo adicional por día.'),
                ],
              ),
            ),

            pw.Spacer(),

            // ── FOOTER
            pw.Divider(color: PdfColor.fromHex('#E5E7EB')),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text('AeeS Acústico — Rental Profesional de Equipos AV',
                    style: const pw.TextStyle(
                        fontSize: 7, color: PdfColors.grey)),
                pw.Text('WhatsApp: +51 999 999 999',
                    style: const pw.TextStyle(
                        fontSize: 7, color: PdfColors.grey)),
              ],
            ),
          ],
        ),
      ),
    );

    // Guardar y compartir
    final bytes = await pdf.save();
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/cotizacion_$numCot.pdf');
    await file.writeAsBytes(bytes);

    await Share.shareXFiles(
      [XFile(file.path)],
      subject: 'Cotización AeeS Acústico — $clienteNombre',
      text: 'Adjuntamos la cotización $numCot para su revisión.',
    );
  }

  static Future<void> previsualizarPdf({
    required String clienteNombre,
    required List<Map<String, dynamic>> items,
    required DateTime fechaInicio,
    required DateTime fechaFin,
    required double total,
  }) async {
    await Printing.layoutPdf(onLayout: (fmt) async {
      final pdf = pw.Document();
      // simplified preview
      pdf.addPage(pw.Page(
        build: (_) => pw.Center(
          child: pw.Text('$clienteNombre — S/. ${_fmt.format(total)}'),
        ),
      ));
      return pdf.save();
    });
  }

  static pw.Widget _cell(
    String text, {
    bool header = false,
    bool bold = false,
    pw.TextAlign align = pw.TextAlign.left,
    PdfColor? color,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: pw.Text(
        text,
        textAlign: align,
        style: pw.TextStyle(
          fontSize: header ? 8 : 9,
          fontWeight: (header || bold)
              ? pw.FontWeight.bold
              : pw.FontWeight.normal,
          color: color,
        ),
      ),
    );
  }

  static pw.Widget _totalRow(String label, double value,
      {bool highlight = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(label,
              style: pw.TextStyle(
                  fontSize: highlight ? 11 : 9,
                  fontWeight: highlight
                      ? pw.FontWeight.bold
                      : pw.FontWeight.normal,
                  color: highlight
                      ? PdfColor.fromHex('#F5A623')
                      : PdfColors.grey700)),
          pw.Text('S/. ${_fmt.format(value)}',
              style: pw.TextStyle(
                  fontSize: highlight ? 13 : 9,
                  fontWeight: highlight
                      ? pw.FontWeight.bold
                      : pw.FontWeight.normal,
                  color: highlight
                      ? PdfColor.fromHex('#F5A623')
                      : PdfColors.black)),
        ],
      ),
    );
  }

  static pw.Widget _termino(String texto) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 2),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text('• ',
              style: const pw.TextStyle(
                  fontSize: 8, color: PdfColors.grey600)),
          pw.Expanded(
            child: pw.Text(texto,
                style: const pw.TextStyle(
                    fontSize: 8, color: PdfColors.grey600)),
          ),
        ],
      ),
    );
  }
}

extension _IntExt on int {
  bool get iseven => this % 2 == 0;
}
