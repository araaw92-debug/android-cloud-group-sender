import 'package:autoreply/core/network/api_client.dart';
import 'package:autoreply/data/models/button_template_model.dart';
import 'package:autoreply/data/models/contact_group_model.dart';
import 'package:autoreply/features/campaigns/models/campaign_draft_model.dart';
import 'package:autoreply/features/campaign_status/models/campaign_status_models.dart';
import 'package:autoreply/features/campaign_status/services/campaign_status_service.dart';
import 'package:autoreply/features/subscription/services/subscription_service.dart';
import 'package:autoreply/features/sync/services/server_sync_service.dart';

class CampaignSendResult {
  final int total;
  final int sent;
  final List<String> failedNumbers;
  final String instanceId;
  final List<CampaignRecipientStatus> items;

  const CampaignSendResult({
    required this.total,
    required this.sent,
    required this.failedNumbers,
    required this.instanceId,
    required this.items,
  });
}

class CampaignSendService {
  final ServerSyncService _syncService = ServerSyncService();
  final SubscriptionService _subscriptionService = SubscriptionService.instance;
  final CampaignStatusService _campaignStatusService = CampaignStatusService();

  Future<CampaignSendResult> sendPlainMessage({
    required String campaignName,
    required ContactGroupModel group,
    required String message,
    required String countryCode,
    required int delaySeconds,
  }) async {
    final instanceId = await _syncService.getActiveInstanceId();
    final recipients = _normalizeContacts(group.contacts, countryCode);
    await _subscriptionService.ensureDirectMessageAccess(recipients.length);
    final failedNumbers = <String>[];
    final items = <CampaignRecipientStatus>[];
    var sent = 0;

    for (var index = 0; index < recipients.length; index++) {
      final recipient = recipients[index];
      try {
        await _syncService.sendMessage(
          instanceId: instanceId,
          number: recipient.number,
          message: message,
        );
        sent++;
        items.add(
          CampaignRecipientStatus(
            index: index + 1,
            name: recipient.name,
            number: recipient.number,
            status: 'sent',
            error: '',
          ),
        );
      } catch (error) {
        failedNumbers.add(recipient.number);
        items.add(
          CampaignRecipientStatus(
            index: index + 1,
            name: recipient.name,
            number: recipient.number,
            status: 'failed',
            error: error.toString(),
          ),
        );
      }

      if (index < recipients.length - 1 && delaySeconds > 0) {
        await Future<void>.delayed(Duration(seconds: delaySeconds));
      }
    }

    await _subscriptionService.recordSuccessfulSend(sent);
    await _saveHistory(
      campaignName: campaignName,
      group: group,
      messageLabel: 'Plain Text',
      messageMode: CampaignMessageMode.text.name,
      delaySeconds: delaySeconds,
      instanceId: instanceId,
      total: recipients.length,
      sent: sent,
      items: items,
    );

    return CampaignSendResult(
      total: recipients.length,
      sent: sent,
      failedNumbers: failedNumbers,
      instanceId: instanceId,
      items: items,
    );
  }

  Future<CampaignSendResult> sendTemplateMessage({
    required String campaignName,
    required ContactGroupModel group,
    required ButtonTemplateModel template,
    required String countryCode,
    required int delaySeconds,
  }) async {
    final instanceId = await _syncService.getActiveInstanceId();
    final templateId = await _resolveTemplateId(template);
    final recipients = _normalizeContacts(group.contacts, countryCode);
    await _subscriptionService.ensureDirectMessageAccess(recipients.length);
    final failedNumbers = <String>[];
    final items = <CampaignRecipientStatus>[];
    var sent = 0;

    for (var index = 0; index < recipients.length; index++) {
      final recipient = recipients[index];
      try {
        await _syncService.sendTemplate(
          instanceId: instanceId,
          number: recipient.number,
          templateId: templateId,
        );
        sent++;
        items.add(
          CampaignRecipientStatus(
            index: index + 1,
            name: recipient.name,
            number: recipient.number,
            status: 'sent',
            error: '',
          ),
        );
      } catch (error) {
        failedNumbers.add(recipient.number);
        items.add(
          CampaignRecipientStatus(
            index: index + 1,
            name: recipient.name,
            number: recipient.number,
            status: 'failed',
            error: error.toString(),
          ),
        );
      }

      if (index < recipients.length - 1 && delaySeconds > 0) {
        await Future<void>.delayed(Duration(seconds: delaySeconds));
      }
    }

    await _subscriptionService.recordSuccessfulSend(sent);
    await _saveHistory(
      campaignName: campaignName,
      group: group,
      messageLabel: 'Template: ${template.name}',
      messageMode: CampaignMessageMode.template.name,
      delaySeconds: delaySeconds,
      instanceId: instanceId,
      total: recipients.length,
      sent: sent,
      items: items,
    );

    return CampaignSendResult(
      total: recipients.length,
      sent: sent,
      failedNumbers: failedNumbers,
      instanceId: instanceId,
      items: items,
    );
  }

  Future<CampaignSendResult> sendMediaMessage({
    required String campaignName,
    required ContactGroupModel group,
    required CampaignMediaType mediaType,
    required String mediaUrl,
    required String caption,
    required String filename,
    required String countryCode,
    required int delaySeconds,
  }) async {
    final instanceId = await _syncService.getActiveInstanceId();
    final recipients = _normalizeContacts(group.contacts, countryCode);
    await _subscriptionService.ensureDirectMessageAccess(recipients.length);
    final failedNumbers = <String>[];
    final items = <CampaignRecipientStatus>[];
    var sent = 0;

    for (var index = 0; index < recipients.length; index++) {
      final recipient = recipients[index];
      try {
        await _syncService.sendMediaMessage(
          instanceId: instanceId,
          number: recipient.number,
          type: mediaType.name,
          mediaUrl: mediaUrl,
          caption: caption,
          filename: filename,
        );
        sent++;
        items.add(
          CampaignRecipientStatus(
            index: index + 1,
            name: recipient.name,
            number: recipient.number,
            status: 'sent',
            error: '',
          ),
        );
      } catch (error) {
        failedNumbers.add(recipient.number);
        items.add(
          CampaignRecipientStatus(
            index: index + 1,
            name: recipient.name,
            number: recipient.number,
            status: 'failed',
            error: error.toString(),
          ),
        );
      }

      if (index < recipients.length - 1 && delaySeconds > 0) {
        await Future<void>.delayed(Duration(seconds: delaySeconds));
      }
    }

    await _subscriptionService.recordSuccessfulSend(sent);
    await _saveHistory(
      campaignName: campaignName,
      group: group,
      messageLabel:
          'Media: ${mediaType.name[0].toUpperCase()}${mediaType.name.substring(1)}',
      messageMode: CampaignMessageMode.media.name,
      delaySeconds: delaySeconds,
      instanceId: instanceId,
      total: recipients.length,
      sent: sent,
      items: items,
    );

    return CampaignSendResult(
      total: recipients.length,
      sent: sent,
      failedNumbers: failedNumbers,
      instanceId: instanceId,
      items: items,
    );
  }

  List<_NormalizedRecipient> _normalizeContacts(
    List<ContactModel> contacts,
    String countryCode,
  ) {
    final seen = <String>{};
    final numbers = <_NormalizedRecipient>[];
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
      numbers.add(_NormalizedRecipient(name: contact.name, number: cleaned));
    }

    return numbers;
  }

  Future<void> _saveHistory({
    required String campaignName,
    required ContactGroupModel group,
    required String messageLabel,
    required String messageMode,
    required int delaySeconds,
    required String instanceId,
    required int total,
    required int sent,
    required List<CampaignRecipientStatus> items,
  }) async {
    try {
      final accessToken = await ApiClient.requireWaziperAccessToken();
      await _campaignStatusService.saveCampaignStatus({
        'access_token': accessToken,
        'user_email': _subscriptionService.currentUser?.email ?? '',
        'campaign_name': campaignName,
        'target_name': group.name,
        'target_count': total,
        'sent_count': sent,
        'failed_count': total - sent,
        'message_mode': messageMode,
        'message_label': messageLabel,
        'delay_seconds': delaySeconds,
        'instance_id': instanceId,
        'items': items.map((item) => item.toJson()).toList(),
      });
    } catch (_) {}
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

class _NormalizedRecipient {
  final String name;
  final String number;

  const _NormalizedRecipient({
    required this.name,
    required this.number,
  });
}
