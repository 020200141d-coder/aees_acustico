// qr_equipo_page.dart — Pantalla de QR dedicada para un equipo.
//
// Muestra el QR en grande, con información del equipo y botones para:
//   · Imprimir (printing package → PDF con QR)
//   · Compartir imagen del QR (share_plus)
//
// Se navega aquí desde el botón "Imprimir QR" del inventario.
// El formato del QR es: aeesac://equipo/{docId}
// Cuando se escanea, app_router.dart interpreta la URL y abre el detalle.
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/theme/app_theme.dart';

class QrEquipoPage extends StatefulWidget {
  final String equipoId;
  final String equipoNombre;
  final String categoria;
  final String modelo;
  final String estado;

  const QrEquipoPage({
    super.key,
    required this.equipoId,
    required this.equipoNombre,
    required this.categoria,
    required this.modelo,
    required this.estado,
  });

  @override
  State<QrEquipoPage> createState() => _QrEquipoPageState();
}

class _QrEquipoPageState extends State<QrEquipoPage> {
  final _qrKey = GlobalKey();
  bool _compartiendo = false;
  bool _imprimiendo = false;

  String get _qrData => 'aeesac://equipo/${widget.equipoId}';

  // Captura el widget QR como bytes PNG para compartir o imprimir
  Future<Uint8List?> _capturarQrBytes() async {
    try {
      final boundary =
          _qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      return byteData?.buffer.asUint8List();
    } catch (e) {
      return null;
    }
  }

  Future<void> _compartir() async {
    setState(() => _compartiendo = true);
    try {
      final bytes = await _capturarQrBytes();
      if (bytes == null || !mounted) return;
      final xFile = XFile.fromData(bytes,
          mimeType: 'image/png', name: 'qr_${widget.equipoId}.png');
      await Share.shareXFiles(
        [xFile],
        text:
            'QR del equipo: ${widget.equipoNombre}\n${widget.categoria} · ${widget.modelo}',
      );
    } finally {
      if (mounted) setState(() => _compartiendo = false);
    }
  }

  Future<void> _imprimir() async {
    setState(() => _imprimiendo = true);
    try {
      final qrImg = await QrPainter(
        data: _qrData,
        version: QrVersions.auto,
        errorCorrectionLevel: QrErrorCorrectLevel.H,
        color: const Color(0xFF000000),
        emptyColor: const Color(0xFFFFFFFF),
      ).toImageData(300);

      if (qrImg == null) return;

      final pdf = pw.Document();
      pdf.addPage(pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        build: (_) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.center,
          children: [
            pw.Text('AeeS Acústico',
                style: pw.TextStyle(
                    fontSize: 24, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 4),
            pw.Text('Sistema de Gestión de Equipos AV',
                style:
                    const pw.TextStyle(fontSize: 12, color: PdfColors.grey600)),
            pw.Divider(height: 30),
            pw.Center(
              child: pw.Container(
                padding: const pw.EdgeInsets.all(20),
                decoration: pw.BoxDecoration(
                  border:
                      pw.Border.all(color: PdfColors.grey300, width: 1),
                  borderRadius: pw.BorderRadius.circular(12),
                ),
                child: pw.Column(children: [
                  pw.Image(
                    pw.MemoryImage(qrImg.buffer.asUint8List()),
                    width: 220,
                    height: 220,
                  ),
                  pw.SizedBox(height: 16),
                  pw.Text(widget.equipoNombre,
                      style: pw.TextStyle(
                          fontSize: 18, fontWeight: pw.FontWeight.bold),
                      textAlign: pw.TextAlign.center),
                  pw.SizedBox(height: 6),
                  pw.Text(widget.categoria,
                      style: const pw.TextStyle(
                          fontSize: 12, color: PdfColors.grey700)),
                  pw.Text('Modelo: ${widget.modelo}',
                      style: const pw.TextStyle(
                          fontSize: 12, color: PdfColors.grey700)),
                  pw.SizedBox(height: 10),
                  pw.Container(
                    padding: const pw.EdgeInsets.symmetric(
                        horizontal: 16, vertical: 6),
                    decoration: pw.BoxDecoration(
                      color: PdfColors.grey100,
                      borderRadius: pw.BorderRadius.circular(20),
                    ),
                    child: pw.Text(_qrData,
                        style: const pw.TextStyle(
                            fontSize: 9, color: PdfColors.grey700)),
                  ),
                ]),
              ),
            ),
            pw.Spacer(),
            pw.Divider(),
            pw.SizedBox(height: 8),
            pw.Text('Escanea el QR para ver el estado en tiempo real',
                style: const pw.TextStyle(
                    fontSize: 10, color: PdfColors.grey600),
                textAlign: pw.TextAlign.center),
          ],
        ),
      ));

      await Printing.layoutPdf(
        onLayout: (_) async => pdf.save(),
        name: 'qr_${widget.equipoNombre.replaceAll(' ', '_')}.pdf',
      );
    } finally {
      if (mounted) setState(() => _imprimiendo = false);
    }
  }

  Color get _colorEstado {
    switch (widget.estado) {
      case 'disponible':    return AppTheme.successColor;
      case 'en_empaque':   return const Color(0xFF5B9CF5);
      case 'en_transporte': return const Color(0xFFF5A623);
      case 'en_evento':    return AppTheme.primaryColor;
      case 'retornando':   return const Color(0xFFAB7DF8);
      case 'en_revision':  return AppTheme.warningColor;
      case 'mantenimiento': return AppTheme.errorColor;
      default:             return AppTheme.textSecondary;
    }
  }

  String get _labelEstado {
    switch (widget.estado) {
      case 'disponible':    return 'Disponible';
      case 'en_empaque':   return 'Empaque';
      case 'en_transporte': return 'En tránsito';
      case 'en_evento':    return 'En evento';
      case 'retornando':   return 'Retornando';
      case 'en_revision':  return 'En revisión';
      case 'mantenimiento': return 'Mantenimiento';
      default:             return widget.estado;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('Código QR del equipo'),
        actions: [
          IconButton(
            onPressed: _compartiendo ? null : _compartir,
            icon: _compartiendo
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.share_outlined),
            tooltip: 'Compartir QR',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          // Info del equipo
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.borderColor, width: 0.5),
            ),
            child: Row(children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.inventory_2_outlined,
                    color: AppTheme.primaryColor, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.equipoNombre,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700)),
                    Text('${widget.categoria}  ·  ${widget.modelo}',
                        style:
                            const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: _colorEstado.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(_labelEstado,
                          style: TextStyle(
                              color: _colorEstado,
                              fontSize: 11,
                              fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ),
            ]),
          ),

          const SizedBox(height: 32),

          // QR principal — grande y centrado
          RepaintBoundary(
            key: _qrKey,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryColor.withOpacity(0.25),
                    blurRadius: 40,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(children: [
                QrImageView(
                  data: _qrData,
                  version: QrVersions.auto,
                  size: 240,
                  backgroundColor: Colors.white,
                  errorCorrectionLevel: QrErrorCorrectLevel.H,
                  embeddedImage: const AssetImage('assets/logo/aeess.jpg'),
                  embeddedImageStyle: const QrEmbeddedImageStyle(
                    size: Size(50, 50),
                  ),
                ),
                const SizedBox(height: 12),
                Text(widget.equipoNombre,
                    style: const TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.w700,
                        fontSize: 14),
                    textAlign: TextAlign.center),
                const SizedBox(height: 2),
                Text(_qrData,
                    style: const TextStyle(
                        color: Colors.black45, fontSize: 9),
                    textAlign: TextAlign.center),
              ]),
            ),
          ),

          const SizedBox(height: 28),

          // Instrucciones
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: AppTheme.primaryColor.withOpacity(0.2), width: 0.8),
            ),
            child: Column(children: [
              const Row(children: [
                Icon(Icons.info_outline,
                    color: AppTheme.primaryColor, size: 16),
                SizedBox(width: 6),
                Text('¿Cómo usar el QR?',
                    style: TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 13)),
              ]),
              const SizedBox(height: 8),
              for (final (n, txt) in [
                (1, 'Pega o adhiere el QR físicamente al equipo'),
                (2, 'El operador escanea con la app → abre el detalle'),
                (3, 'Cambia el estado desde la pantalla de escaneo'),
              ]) ...[
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text('$n',
                          style: const TextStyle(
                              color: AppTheme.primaryColor, fontSize: 10)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(txt,
                        style: const TextStyle(
                            color: AppTheme.textSecondary, fontSize: 12)),
                  ),
                ]),
                const SizedBox(height: 4),
              ],
            ]),
          ),

          const SizedBox(height: 24),

          // Botón imprimir — grande y prominente
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _imprimiendo ? null : _imprimir,
              icon: _imprimiendo
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.black))
                  : const Icon(Icons.print_outlined),
              label: Text(_imprimiendo ? 'Preparando PDF...' : 'Imprimir QR'),
              style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w600)),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _compartiendo ? null : _compartir,
              icon: const Icon(Icons.share_outlined),
              label: const Text('Compartir imagen del QR'),
              style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14)),
            ),
          ),
          const SizedBox(height: 30),
        ]),
      ),
    );
  }
}
