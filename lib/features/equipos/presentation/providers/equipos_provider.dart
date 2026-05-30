// ============================================================================
//  lib/features/equipos/presentation/providers/equipos_provider.dart
//
//  STATE MANAGEMENT — Equipos
//  Patrón del curso: AsyncNotifierProvider con Riverpod
// ============================================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection_container.dart';
import '../../domain/entities/equipo.dart';
import '../../domain/usecases/get_equipos_usecase.dart';
import '../../domain/usecases/search_equipos_usecase.dart';
import '../../domain/usecases/get_equipos_disponibles_usecase.dart';

// ── Estado ───────────────────────────────────────────────────────────────────
class EquiposState {
  final List<Equipo> equipos;
  final List<Equipo> equiposFiltrados;
  final bool         isLoading;
  final String?      error;
  final String       queryBusqueda;
  final CategoriaEquipo? filtroCategoria;

  const EquiposState({
    this.equipos            = const [],
    this.equiposFiltrados   = const [],
    this.isLoading          = false,
    this.error,
    this.queryBusqueda      = '',
    this.filtroCategoria,
  });

  EquiposState copyWith({
    List<Equipo>?    equipos,
    List<Equipo>?    equiposFiltrados,
    bool?            isLoading,
    String?          error,
    String?          queryBusqueda,
    CategoriaEquipo? filtroCategoria,
  }) {
    return EquiposState(
      equipos:          equipos          ?? this.equipos,
      equiposFiltrados: equiposFiltrados ?? this.equiposFiltrados,
      isLoading:        isLoading        ?? this.isLoading,
      error:            error,
      queryBusqueda:    queryBusqueda    ?? this.queryBusqueda,
      filtroCategoria:  filtroCategoria  ?? this.filtroCategoria,
    );
  }
}

// ── Notifier ─────────────────────────────────────────────────────────────────
class EquiposNotifier extends AsyncNotifier<EquiposState> {

  @override
  Future<EquiposState> build() async {
    return _cargarEquipos();
  }

  Future<EquiposState> _cargarEquipos() async {
    final usecase = sl<GetEquiposUseCase>();
    final result  = await usecase();

    return result.fold(
      (failure) => EquiposState(error: failure.message),
      (equipos) => EquiposState(
        equipos:          equipos,
        equiposFiltrados: equipos,
      ),
    );
  }

  /// Búsqueda por nombre
  Future<void> buscar(String query) async {
    state = const AsyncValue.loading();

    if (query.isEmpty) {
      state = AsyncValue.data(await _cargarEquipos());
      return;
    }

    final usecase = sl<SearchEquiposUseCase>();
    final result  = await usecase(query);

    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.empty),
      (equipos) => AsyncValue.data(
        EquiposState(equipos: equipos, equiposFiltrados: equipos, queryBusqueda: query),
      ),
    );
  }

  /// Filtrar por categoría localmente (sin nueva petición)
  void filtrarPorCategoria(CategoriaEquipo? categoria) {
    final current = state.value;
    if (current == null) return;

    final filtrados = categoria == null
        ? current.equipos
        : current.equipos.where((e) => e.categoria == categoria).toList();

    state = AsyncValue.data(
      current.copyWith(
        equiposFiltrados: filtrados,
        filtroCategoria:  categoria,
      ),
    );
  }

  /// Recargar desde Firestore
  Future<void> recargar() async {
    state = const AsyncValue.loading();
    state = AsyncValue.data(await _cargarEquipos());
  }
}

// ── Providers ────────────────────────────────────────────────────────────────
final equiposProvider =
    AsyncNotifierProvider<EquiposNotifier, EquiposState>(
  EquiposNotifier.new,
);

/// Provider de equipos disponibles para una fecha específica
final equiposDisponiblesProvider = FutureProvider.family<
    List<Equipo>, ({DateTime desde, DateTime hasta})>((ref, params) async {
  final usecase = sl<GetEquiposDisponiblesUseCase>();
  final result  = await usecase(desde: params.desde, hasta: params.hasta);

  return result.fold(
    (failure) => throw Exception(failure.message),
    (equipos) => equipos,
  );
});