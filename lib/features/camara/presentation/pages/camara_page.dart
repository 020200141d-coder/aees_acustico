import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
class CamaraPage extends StatelessWidget {
  final String? equipoId;
  final String  tipoFoto;
  const CamaraPage({super.key, this.equipoId,
      this.tipoFoto = 'catalogo'});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppTheme.bgDark,
    appBar: AppBar(title: const Text('Cámara')),
    body: Center(child: Text('Tipo: $tipoFoto')),
  );
}