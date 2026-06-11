// camara_page.dart — Fotografía y subida a Firebase Storage.
//
// El error "no object exists at the desired reference" ocurre cuando:
//   1. Firebase Storage no está habilitado en el proyecto
//   2. Las reglas de Storage bloquean la escritura (modo producción por defecto)
//
// Reglas recomendadas en Firebase Console → Storage → Rules:
//   rules_version = '2';
//   service firebase.storage {
//     match /b/{bucket}/o {
//       match /{allPaths=**} {
//         allow read, write: if request.auth != null;
//       }
//     }
//   }
//
// Flujo: tomar/galería → preview → subir → URL guardada en Firestore campo 'fotoUrl'.
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/theme/app_theme.dart';

class CamaraPage extends StatefulWidget {
  final String? equipoId;
  final String  tipoFoto;
  const CamaraPage({super.key, this.equipoId, this.tipoFoto = 'catalogo'});

  @override
  State<CamaraPage> createState() => _CamaraPageState();
}

class _CamaraPageState extends State<CamaraPage> {
  final _picker = ImagePicker();
  File?   _imagen;
  bool    _subiendo = false;
  double  _progreso = 0;
  String? _urlFinal;
  String  _tipo     = 'catalogo';
  String? _errorDetalle;

  final _tipos = ['catalogo', 'estado_inicial', 'entrega', 'devolucion', 'observacion'];

  @override
  void initState() {
    super.initState();
    _tipo = widget.tipoFoto;
  }

  Future<void> _tomar() async {
    final f = await _picker.pickImage(source: ImageSource.camera, imageQuality: 80);
    if (f != null && mounted) {
      setState(() { _imagen = File(f.path); _urlFinal = null; _errorDetalle = null; });
    }
  }

  Future<void> _galeria() async {
    final f = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (f != null && mounted) {
      setState(() { _imagen = File(f.path); _urlFinal = null; _errorDetalle = null; });
    }
  }

  Future<void> _subir() async {
    if (_imagen == null) return;
    setState(() { _subiendo = true; _progreso = 0; _errorDetalle = null; });
    try {
      final ts = DateTime.now().millisecondsSinceEpoch;
      final equipoPath = (widget.equipoId?.isNotEmpty ?? false)
          ? widget.equipoId!
          : 'general';
      final nombre = '${_tipo}_$ts.jpg';
      final ref = FirebaseStorage.instance
          .ref()
          .child('equipos/$equipoPath/$nombre');

      // Escuchar progreso del upload
      final uploadTask = ref.putFile(_imagen!);
      uploadTask.snapshotEvents.listen((snap) {
        if (mounted && snap.totalBytes > 0) {
          setState(() => _progreso = snap.bytesTransferred / snap.totalBytes);
        }
      });

      // Esperar que el upload complete y verificar estado
      final snapshot = await uploadTask;
      if (snapshot.state != TaskState.success) {
        throw Exception('La subida no se completó correctamente (state: ${snapshot.state})');
      }

      final url = await ref.getDownloadURL();

      // Actualizar fotoUrl en el documento del equipo
      if (widget.equipoId?.isNotEmpty ?? false) {
        await FirebaseFirestore.instance
            .collection('equipos')
            .doc(widget.equipoId)
            .update({'fotoUrl': url});
      }

      if (mounted) {
        setState(() { _urlFinal = url; _subiendo = false; });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Foto guardada correctamente'),
            backgroundColor: AppTheme.successColor,
          ),
        );
      }
    } catch (e) {
      final esReglas = e.toString().contains('unauthorized') ||
          e.toString().contains('User does not have permission') ||
          e.toString().contains('does not exist');

      if (mounted) {
        setState(() {
          _subiendo = false;
          _errorDetalle = esReglas
              ? 'Sin permiso en Firebase Storage.\n'
                'Configura las reglas en: Firebase Console → Storage → Rules\n'
                'Permite writes para usuarios autenticados.'
              : 'Error técnico: $e';
        });
      }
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
          onPressed: () => context.canPop() ? context.pop() : context.go('/home'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          // Tipo de foto
          Text('Tipo de foto:', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8, runSpacing: 8,
            children: _tipos.map((t) {
              final sel = t == _tipo;
              return GestureDetector(
                onTap: () => setState(() => _tipo = t),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: sel ? AppTheme.primaryColor.withOpacity(0.2) : AppTheme.bgCard,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: sel ? AppTheme.primaryColor : AppTheme.borderColor,
                      width: sel ? 1.5 : 0.5,
                    ),
                  ),
                  child: Text(t.replaceAll('_', ' '),
                      style: TextStyle(
                          color: sel ? AppTheme.primaryColor : AppTheme.textSecondary,
                          fontSize: 12)),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 16),

          // Vista previa
          GestureDetector(
            onTap: _tomar,
            child: Container(
              height: 240,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppTheme.bgCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.borderColor, width: 0.5),
              ),
              child: _imagen != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.file(_imagen!, fit: BoxFit.cover))
                  : const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.camera_alt_outlined,
                            size: 64, color: AppTheme.textSecondary),
                        SizedBox(height: 8),
                        Text('Toca para tomar foto',
                            style: TextStyle(color: AppTheme.textSecondary)),
                        SizedBox(height: 4),
                        Text('o usa el botón "Galería"',
                            style: TextStyle(
                                color: AppTheme.textSecondary, fontSize: 12)),
                      ],
                    ),
            ),
          ),

          const SizedBox(height: 12),

          // Botones cámara / galería
          Row(children: [
            Expanded(child: ElevatedButton.icon(
              onPressed: _subiendo ? null : _tomar,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Cámara'),
            )),
            const SizedBox(width: 8),
            Expanded(child: OutlinedButton.icon(
              onPressed: _subiendo ? null : _galeria,
              icon: const Icon(Icons.photo_library),
              label: const Text('Galería'),
            )),
          ]),

          if (_imagen != null) ...[
            const SizedBox(height: 12),
            if (_subiendo) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: _progreso,
                  minHeight: 6,
                  backgroundColor: AppTheme.borderColor,
                  color: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(height: 4),
              Text('Subiendo: ${(_progreso * 100).toStringAsFixed(0)}%',
                  style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 8),
            ],
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _subiendo ? null : _subir,
                icon: _subiendo
                    ? const SizedBox(
                        width: 18, height: 18,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: AppTheme.bgDark))
                    : const Icon(Icons.cloud_upload),
                label: Text(_subiendo ? 'Subiendo...' : 'Guardar foto'),
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.successColor,
                    foregroundColor: Colors.white),
              ),
            ),
          ],

          // Error con diagnóstico específico
          if (_errorDetalle != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.errorColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: AppTheme.errorColor.withOpacity(0.4), width: 0.8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(children: [
                    Icon(Icons.error_outline,
                        color: AppTheme.errorColor, size: 18),
                    SizedBox(width: 6),
                    Text('Error al subir foto',
                        style: TextStyle(
                            color: AppTheme.errorColor,
                            fontWeight: FontWeight.w600)),
                  ]),
                  const SizedBox(height: 8),
                  Text(_errorDetalle!,
                      style: const TextStyle(
                          color: AppTheme.textSecondary, fontSize: 12)),
                ],
              ),
            ),
          ],

          // Confirmación de éxito
          if (_urlFinal != null) ...[
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.check_circle, color: AppTheme.successColor),
                title: const Text('Foto guardada en Firebase'),
                subtitle: Text(_urlFinal!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => context.canPop() ? context.pop() : context.go('/inventario'),
                icon: const Icon(Icons.arrow_back_outlined, size: 16),
                label: const Text('Volver al inventario'),
              ),
            ),
          ],
        ]),
      ),
    );
  }
}
