// ============================================================================
//  lib/features/camara/presentation/pages/camara_page.dart
//  Cámara real con image_picker + subida a Firebase Storage
// ============================================================================
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/theme/app_theme.dart';

class CamaraPage extends StatefulWidget {
  final String? equipoId;
  final String  tipoFoto;
  const CamaraPage({super.key, this.equipoId,
      this.tipoFoto = 'catalogo'});

  @override
  State<CamaraPage> createState() => _CamaraPageState();
}

class _CamaraPageState extends State<CamaraPage> {
  final _picker    = ImagePicker();
  File?  _imagen;
  bool   _subiendo = false;
  String? _urlSubida;
  String  _tipoSeleccionado = 'estado_inicial';

  final _tipos = [
    'estado_inicial',
    'entrega',
    'devolucion',
    'catalogo',
    'observacion',
  ];

  Future<void> _tomarFoto() async {
    final file = await _picker.pickImage(
      source:       ImageSource.camera,
      imageQuality: 85,
    );
    if (file != null) {
      setState(() => _imagen = File(file.path));
    }
  }

  Future<void> _elegirGaleria() async {
    final file = await _picker.pickImage(
      source:       ImageSource.gallery,
      imageQuality: 85,
    );
    if (file != null) {
      setState(() => _imagen = File(file.path));
    }
  }

  Future<void> _subirFoto() async {
    if (_imagen == null) return;
    setState(() => _subiendo = true);
    try {
      final nombre =
          '${widget.equipoId ?? 'equipo'}_${_tipoSeleccionado}_'
          '${DateTime.now().millisecondsSinceEpoch}.jpg';
      final ref = FirebaseStorage.instance
          .ref()
          .child('equipos/${widget.equipoId ?? 'general'}/$nombre');
      await ref.putFile(_imagen!);
      final url = await ref.getDownloadURL();
      setState(() => _urlSubida = url);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Foto subida exitosamente'),
            backgroundColor: AppTheme.successColor,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _subiendo = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('Foto del equipo'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go('/home'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── Visor de imagen ──────────────────────────────────
            GestureDetector(
              onTap: _tomarFoto,
              child: Container(
                height: 260,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppTheme.bgCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: AppTheme.borderColor, width: 0.5),
                ),
                child: _imagen != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.file(_imagen!,
                            fit: BoxFit.cover),
                      )
                    : const Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          Icon(Icons.camera_alt_outlined,
                              size: 64,
                              color: AppTheme.textSecondary),
                          SizedBox(height: 12),
                          Text('Toca para tomar foto',
                              style: TextStyle(
                                  color: AppTheme.textSecondary)),
                        ],
                      ),
              ),
            ),

            const SizedBox(height: 16),

            // ── Tipo de foto ─────────────────────────────────────
            Text('Tipo de foto:',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _tipos.map((t) {
                final sel = t == _tipoSeleccionado;
                return GestureDetector(
                  onTap: () =>
                      setState(() => _tipoSeleccionado = t),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: sel
                          ? AppTheme.primaryColor
                              .withOpacity(0.2)
                          : AppTheme.bgCard,
                      borderRadius:
                          BorderRadius.circular(20),
                      border: Border.all(
                        color: sel
                            ? AppTheme.primaryColor
                            : AppTheme.borderColor,
                        width: 0.5,
                      ),
                    ),
                    child: Text(
                      t.replaceAll('_', ' '),
                      style: TextStyle(
                        color: sel
                            ? AppTheme.primaryColor
                            : AppTheme.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 20),

            // ── Botones ──────────────────────────────────────────
            Row(children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _tomarFoto,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Cámara'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _elegirGaleria,
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Galería'),
                ),
              ),
            ]),

            const SizedBox(height: 12),

            if (_imagen != null)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _subiendo ? null : _subirFoto,
                  icon: _subiendo
                      ? const SizedBox(
                          width: 18, height: 18,
                          child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppTheme.bgDark))
                      : const Icon(Icons.cloud_upload),
                  label: Text(_subiendo
                      ? 'Subiendo...'
                      : 'Guardar en Firebase'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.successColor,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),

            if (_urlSubida != null) ...[
              const SizedBox(height: 12),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.check_circle,
                      color: AppTheme.successColor),
                  title: const Text('Foto guardada'),
                  subtitle: Text(_urlSubida!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context)
                          .textTheme.bodySmall),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}