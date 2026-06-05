import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart' as ll;
import '../../../../core/theme/app_theme.dart';

class UbicacionPage extends StatefulWidget {
  const UbicacionPage({super.key});

  @override
  State<UbicacionPage> createState() => _UbicacionPageState();
}

class _UbicacionPageState extends State<UbicacionPage> {
  ll.LatLng?     _miPosicion;
  bool           _cargando = false;
  final _mapCtrl = MapController();
  final List<Marker> _marcadores = [];

  @override
  void initState() {
    super.initState();
    _obtenerUbicacion();
  }

  Future<void> _obtenerUbicacion() async {
    setState(() => _cargando = true);
    try {
      LocationPermission permiso =
          await Geolocator.checkPermission();
      if (permiso == LocationPermission.denied) {
        permiso = await Geolocator.requestPermission();
      }
      if (permiso == LocationPermission.deniedForever) {
        _showMsg('Permiso de ubicación denegado');
        return;
      }
      final pos = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      setState(() {
        _miPosicion = ll.LatLng(pos.latitude, pos.longitude);
        _marcadores.add(
          Marker(
            point: _miPosicion!,
            width: 40, height: 40,
            child: const Icon(Icons.my_location,
                color: AppTheme.primaryColor, size: 36),
          ),
        );
      });
      _mapCtrl.move(_miPosicion!, 14);
    } catch (e) {
      _showMsg('No se pudo obtener ubicación: $e');
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
  }

  Future<void> _registrarEntrega(
      String reservaId, String clienteNombre) async {
    if (_miPosicion == null) {
      await _obtenerUbicacion();
      if (_miPosicion == null) return;
    }
    await FirebaseFirestore.instance
        .collection('reservas')
        .doc(reservaId)
        .update({
      'latEntrega': _miPosicion!.latitude,
      'lngEntrega': _miPosicion!.longitude,
      'estado':     'activa',
      'fechaEntrega': DateTime.now().toIso8601String(),
    });

    // Agregar marcador de la entrega en el mapa
    setState(() {
      _marcadores.add(
        Marker(
          point: _miPosicion!,
          width: 44, height: 44,
          child: Column(
            children: [
              const Icon(Icons.location_on,
                  color: AppTheme.errorColor, size: 32),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 4, vertical: 1),
                color: AppTheme.bgCard,
                child: Text(clienteNombre,
                    style: const TextStyle(
                        fontSize: 9,
                        color: AppTheme.textPrimary)),
              ),
            ],
          ),
        ),
      );
    });

    _showMsg('Entrega registrada para $clienteNombre');
  }

  void _showMsg(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('Mapa de entregas'),
        actions: [
          IconButton(
            icon: _cargando
                ? const SizedBox(
                    width: 20, height: 20,
                    child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppTheme.primaryColor))
                : const Icon(Icons.my_location),
            onPressed: _obtenerUbicacion,
          ),
        ],
      ),
      body: Column(
        children: [
          // Mapa
          Expanded(
            flex: 3,
            child: _miPosicion == null
                ? Center(
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        _cargando
                            ? const CircularProgressIndicator()
                            : const Icon(Icons.map_outlined,
                                size: 64,
                                color: AppTheme.textSecondary),
                        const SizedBox(height: 12),
                        Text(
                          _cargando
                              ? 'Obteniendo ubicación...'
                              : 'Sin ubicación disponible',
                          style: const TextStyle(
                              color: AppTheme.textSecondary),
                        ),
                      ],
                    ),
                  )
                : FlutterMap(
                    mapController: _mapCtrl,
                    options: MapOptions(
                      initialCenter: _miPosicion!,
                      initialZoom:   14,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName:
                            'com.aees.acustico',
                      ),
                      MarkerLayer(markers: _marcadores),
                    ],
                  ),
          ),

          // Lista reservas activas
          Expanded(
            flex: 2,
            child: Container(
              color: AppTheme.bgCard,
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                        16, 12, 16, 6),
                    child: Text('Entregas pendientes',
                        style: Theme.of(context)
                            .textTheme.titleMedium),
                  ),
                  Expanded(
                    child: StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection('reservas')
                          .where('estado',
                              whereIn: [
                                'confirmada',
                                'pendiente'
                              ])
                          .snapshots(),
                      builder: (ctx, snap) {
                        final docs = snap.data?.docs ?? [];
                        if (docs.isEmpty) {
                          return const Center(
                            child: Text(
                              'Sin entregas pendientes',
                              style: TextStyle(
                                  color:
                                      AppTheme.textSecondary),
                            ),
                          );
                        }
                        return ListView.builder(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12),
                          itemCount: docs.length,
                          itemBuilder: (ctx, i) {
                            final d = docs[i].data()
                                as Map<String, dynamic>;
                            return Card(
                              margin: const EdgeInsets.only(
                                  bottom: 6),
                              child: ListTile(
                                leading: const Icon(
                                    Icons.location_on,
                                    color:
                                        AppTheme.primaryColor),
                                title: Text(
                                  d['clienteNombre'] ?? '',
                                  style: Theme.of(ctx)
                                      .textTheme.titleMedium,
                                ),
                                subtitle: Text(
                                  d['equipoNombre'] ?? '',
                                  style: Theme.of(ctx)
                                      .textTheme.bodySmall,
                                ),
                                trailing: ElevatedButton(
                                  style:
                                      ElevatedButton.styleFrom(
                                    padding:
                                        const EdgeInsets
                                            .symmetric(
                                            horizontal: 10,
                                            vertical: 6),
                                    textStyle: const TextStyle(
                                        fontSize: 11),
                                  ),
                                  onPressed: () =>
                                      _registrarEntrega(
                                    docs[i].id,
                                    d['clienteNombre'] ?? '',
                                  ),
                                  child: const Text(
                                      'Registrar'),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}