import 'package:autoreply/core/network/api_client.dart';
import 'package:autoreply/data/local/linked_whatsapp_storage.dart';
import 'package:autoreply/data/models/button_template_model.dart';
import 'package:autoreply/data/models/contact_group_model.dart';

class ServerSyncService {
  final LinkedWhatsappStorage _linkedWhatsappStorage = LinkedWhatsappStorage();

  Future<int?> syncContactGroup(ContactGroupModel group) async {
    final response = await ApiClient.post('api/sync_contacts', {
      'access_token': ApiClient.waziparAccessToken,
      'group_name': group.name,
      'source': group.source,
      'contacts': group.contacts
          .map((contact) => {
                'name': contact.name,
                'number': contact.number,
              })
          .toList(),
    });

    if (response['status'] != 'success') {
      throw Exception(response['message'] ?? 'Failed to sync contacts');
    }

    return response['data']?['server_group_id'] as int?;
  }

  Future<String?> syncTemplate(ButtonTemplateModel template) async {
    if (template.templateType == TemplateLibraryType.list) {
      final response = await ApiClient.post('api/sync_list_templates', {
        'access_token': ApiClient.waziparAccessToken,
        'name': template.name,
        'title': template.title,
        'caption': template.caption,
        'footer': template.footer,
        'button_text': template.listButtonText,
        'sections': template.sections
            .map(
              (section) => {
                'title': section.title,
                'rows': section.rows
                    .map(
                      (row) => {
                        'id': row.id,
                        'title': row.title,
                        'description': row.description,
                      },
                    )
                    .toList(),
              },
            )
            .toList(),
      });

      if (response['status'] != 'success') {
        throw Exception(response['message'] ?? 'Failed to sync list template');
      }

      return response['data']?['server_template_id']?.toString();
    }

    final response = await ApiClient.post('api/sync_templates', {
      'access_token': ApiClient.waziparAccessToken,
      'name': template.name,
      'title': template.title,
      'caption': template.caption,
      'footer': template.footer,
      'image_url': template.imageUrl,
      'buttons': template.buttons
          .map((button) => {
                'type': button.type.name,
                'displayText': button.displayText,
                'url': button.url,
                'phoneNumber': button.phoneNumber,
                'copyText': button.copyText,
              })
          .toList(),
    });

    if (response['status'] != 'success') {
      throw Exception(response['message'] ?? 'Failed to sync template');
    }

    return response['data']?['server_template_id']?.toString();
  }

  Future<String> getActiveInstanceId() async {
    final savedAccount = await _linkedWhatsappStorage.load();
    final savedInstanceId = savedAccount?.instanceId ?? '';
    if (savedInstanceId.isNotEmpty) {
      return savedInstanceId;
    }

    final response = await ApiClient.get('api/active_instance', {
      'access_token': ApiClient.waziparAccessToken,
    });

    if (response['status'] == 'success') {
      final instanceId = response['data']?['instance_id']?.toString() ?? '';
      if (instanceId.isNotEmpty) {
        return instanceId;
      }
    }

    throw Exception(response['message'] ?? 'No active WhatsApp instance found');
  }

  Future<Map<String, dynamic>> sendMessage({
    required String instanceId,
    required String number,
    required String message,
  }) async {
    final response = await ApiClient.post('api/send', {
      'access_token': ApiClient.waziparAccessToken,
      'instance_id': instanceId,
      'number': number,
      'type': 'text',
      'message': message,
    });

    if (response['status'] != 'success') {
      throw Exception(response['message'] ?? 'Failed to send message');
    }

    return response;
  }

  Future<Map<String, dynamic>> sendMediaMessage({
    required String instanceId,
    required String number,
    required String type,
    required String mediaUrl,
    String caption = '',
    String filename = '',
  }) async {
    final response = await ApiClient.post('api/send', {
      'access_token': ApiClient.waziparAccessToken,
      'instance_id': instanceId,
      'number': number,
      'type': type,
      'message': caption,
      'media_url': mediaUrl,
      'filename': filename,
    });

    if (response['status'] != 'success') {
      throw Exception(response['message'] ?? 'Failed to send media message');
    }

    return response;
  }

  Future<Map<String, dynamic>> sendTemplate({
    required String instanceId,
    required String number,
    required String templateId,
  }) async {
    final response = await ApiClient.post('api/send', {
      'access_token': ApiClient.waziparAccessToken,
      'instance_id': instanceId,
      'number': number,
      'type': 'template',
      'template_id': templateId,
    });

    if (response['status'] != 'success') {
      throw Exception(response['message'] ?? 'Failed to send template');
    }

    return response;
  }
}
