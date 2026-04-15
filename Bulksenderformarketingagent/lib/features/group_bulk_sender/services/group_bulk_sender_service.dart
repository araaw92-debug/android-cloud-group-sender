import 'package:autoreply/features/group_bulk_sender/models/group_batch_model.dart';
import 'package:autoreply/features/sync/services/server_sync_service.dart';
import 'package:autoreply/features/whatsapp/models/whatsapp_group_model.dart';

class GroupBulkSendResult {
  final int total;
  final int sent;
  final List<String> failedGroupIds;

  const GroupBulkSendResult({
    required this.total,
    required this.sent,
    required this.failedGroupIds,
  });
}

class GroupBulkSenderService {
  final ServerSyncService _syncService = ServerSyncService();

  Future<GroupBulkSendResult> sendText({
    required GroupBatchModel batch,
    required String message,
    required int delaySeconds,
  }) {
    return _send(
      batch: batch,
      delaySeconds: delaySeconds,
      sender: (group, instanceId) => _syncService.sendMessage(
        instanceId: instanceId,
        number: group.id,
        message: message,
      ),
    );
  }

  Future<GroupBulkSendResult> sendMedia({
    required GroupBatchModel batch,
    required GroupBroadcastMediaType mediaType,
    required String mediaUrl,
    required String caption,
    required String filename,
    required int delaySeconds,
  }) {
    return _send(
      batch: batch,
      delaySeconds: delaySeconds,
      sender: (group, instanceId) => _syncService.sendMediaMessage(
        instanceId: instanceId,
        number: group.id,
        type: mediaType.name,
        mediaUrl: mediaUrl,
        caption: caption,
        filename: filename,
      ),
    );
  }

  Future<GroupBulkSendResult> _send({
    required GroupBatchModel batch,
    required int delaySeconds,
    required Future<void> Function(WhatsappGroupModel group, String instanceId) sender,
  }) async {
    final instanceId = await _syncService.getActiveInstanceId();
    final failed = <String>[];
    var sent = 0;

    for (var index = 0; index < batch.groups.length; index++) {
      final group = batch.groups[index];
      try {
        await sender(group, instanceId);
        sent++;
      } catch (_) {
        failed.add(group.id);
      }

      if (index < batch.groups.length - 1 && delaySeconds > 0) {
        await Future<void>.delayed(Duration(seconds: delaySeconds));
      }
    }

    return GroupBulkSendResult(
      total: batch.groups.length,
      sent: sent,
      failedGroupIds: failed,
    );
  }
}
