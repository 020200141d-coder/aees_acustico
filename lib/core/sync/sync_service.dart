// ============================================================================
//  lib/core/sync/sync_service.dart
//  Sincronización offline → Firestore cuando vuelve la conexión
// ============================================================================
import '../database/app_database.dart';
import '../database/daos/sync_queue_dao.dart';

class SyncService {
  final AppDatabase  db;
  final SyncQueueDao syncQueueDao;

  SyncService({required this.db, required this.syncQueueDao});

  Future<void> syncPending() async {
    final pending = await syncQueueDao.getPending();
    for (final item in pending) {
      try {
        // TODO: enviar cada item a Firestore según item.operation
        await syncQueueDao.markSynced(item.id);
      } catch (_) {
        // Si falla, se intentará en la próxima sincronización
      }
    }
  }
}