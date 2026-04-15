import 'package:autoreply/data/models/button_template_model.dart';
import 'package:autoreply/data/models/contact_group_model.dart';
import 'package:autoreply/features/campaigns/models/campaign_draft_model.dart';
import 'package:autoreply/features/sync/services/server_sync_service.dart';

class CampaignSendResult {
  final int total;
  final int sent;
  final List<String> failedNumbers;
  final String instanceId;

  const CampaignSendResult({
    required this.total,
    required this.sent,
    required this.failedNumbers,
    required this.instanceId,
  });
}

class CampaignSendService {
  final ServerSyncService _syncService = ServerSyncService();

  Future<CampaignSendResult> sendPlainMessage({
    required ContactGroupModel group,
    required String message,
    required String countryCode,
    required int delaySeconds,
  }) async {
    final instanceId = await _syncService.getActiveInstanceId();
    final numbers = _normalizeNumbers(group.contacts, countryCode);
    final failedNumbers = <String>[];
    var sent = 0;

    for (var index = 0; index < numbers.length; index++) {
      final number = numbers[index];
      try {
        await _syncService.sendMessage(
          instanceId: instanceId,
          number: number,
          message: message,
        );
        sent++;
      } catch (_) {
        failedNumbers.add(number);
      }

      if (index < numbers.length - 1 && delaySeconds > 0) {
        await Future<void>.delayed(Duration(seconds: delaySeconds));
      }
    }

    return CampaignSendResult(
      total: numbers.length,
      sent: sent,
      failedNumbers: failedNumbers,
      instanceId: instanceId,
    );
  }

  Future<CampaignSendResult> sendTemplateMessage({
    required ContactGroupModel group,
    required ButtonTemplateModel template,
    required String countryCode,
    required int delaySeconds,
  }) async {
    final instanceId = await _syncService.getActiveInstanceId();
    final templateId = await _resolveTemplateId(template);
    final numbers = _normalizeNumbers(group.contacts, countryCode);
    final failedNumbers = <String>[];
    var sent = 0;

    for (var index = 0; index < numbers.length; index++) {
      final number = numbers[index];
      try {
        await _syncService.sendTemplate(
          instanceId: instanceId,
          number: number,
          templateId: templateId,
        );
        sent++;
      } catch (_) {
        failedNumbers.add(number);
      }

      if (index < numbers.length - 1 && delaySeconds > 0) {
        await Future<void>.delayed(Duration(seconds: delaySeconds));
      }
    }

    return CampaignSendResult(
      total: numbers.length,
      sent: sent,
      failedNumbers: failedNumbers,
      instanceId: instanceId,
    );
  }

  Future<CampaignSendResult> sendMediaMessage({
    required ContactGroupModel group,
    required CampaignMediaType mediaType,
    required String mediaUrl,
    required String caption,
    required String filename,
    required String countryCode,
    required int delaySeconds,
  }) async {
    final instanceId = await _syncService.getActiveInstanceId();
    final numbers = _normalizeNumbers(group.contacts, countryCode);
    final failedNumbers = <String>[];
    var sent = 0;

    for (var index = 0; index < numbers.length; index++) {
      final number = numbers[index];
      try {
        await _syncService.sendMediaMessage(
          instanceId: instanceId,
          number: number,
          type: mediaType.name,
          mediaUrl: mediaUrl,
          caption: caption,
          filename: filename,
        );
        sent++;
      } catch (_) {
        failedNumbers.add(number);
      }

      if (index < numbers.length - 1 && delaySeconds > 0) {
        await Future<void>.delayed(Duration(seconds: delaySeconds));
      }
    }

    return CampaignSendResult(
      total: numbers.length,
      sent: sent,
      failedNumbers: failedNumbers,
      instanceId: instanceId,
    );
  }

  List<String> _normalizeNumbers(List<ContactModel> contacts, String countryCode) {
    final seen = <String>{};
    final numbers = <String>[];
    final cleanedCountryCode = countryCode.replaceAll(RegExp(r'[^0-9]'), '');

    for (final contact in contacts) {
      var cleaned = contact.number.replaceAll(RegExp(r'[^0-9]'), '');
      if (cleaned.isEmpty) {
        continue;
      }

      if (cleanedCountryCode.isNotEmpty && !cleaned.startsWith(cleanedCountryCode)) {
        cleaned = '$cleanedCountryCode$cleaned';
      }

      if (cleaned.isEmpty || seen.contains(cleaned)) {
        continue;
      }

      seen.add(cleaned);
      numbers.add(cleaned);
    }

    return numbers;
  }

  Future<String> _resolveTemplateId(ButtonTemplateModel template) async {
    final existingServerId = template.serverId ?? '';
    if (existingServerId.isNotEmpty && !RegExp(r'^\d+$').hasMatch(existingServerId)) {
      return existingServerId;
    }

    if (existingServerId.isNotEmpty && RegExp(r'^\d+$').hasMatch(existingServerId)) {
      // Older app builds stored numeric row IDs. Re-sync once to get the stable template UUID.
      final migratedId = await _syncService.syncTemplate(template);
      if (migratedId != null && migratedId.isNotEmpty) {
        return migratedId;
      }
      return template.serverId!;
    }

    final serverId = await _syncService.syncTemplate(template);
    if (serverId == null || serverId.isEmpty) {
      throw Exception('Template is not synced to server yet');
    }

    return serverId;
  }
}
