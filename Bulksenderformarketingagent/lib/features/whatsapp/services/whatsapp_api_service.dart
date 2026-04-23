import 'package:autoreply/core/network/api_client.dart';
import 'package:autoreply/data/local/linked_whatsapp_storage.dart';
import 'package:autoreply/features/whatsapp/models/whatsapp_group_model.dart';

class WhatsappPairingSession {
  final String instanceId;
  final String pairCode;
  final String phone;
  final String? qrCode;

  const WhatsappPairingSession({
    required this.instanceId,
    required this.pairCode,
    required this.phone,
    this.qrCode,
  });
}

class WhatsappConnectionStatus {
  final bool connected;
  final String? name;
  final String? wid;
  final String? avatar;

  const WhatsappConnectionStatus({
    required this.connected,
    this.name,
    this.wid,
    this.avatar,
  });
}

class ActiveWhatsappInstance {
  final String instanceId;
  final String? linkedNumber;
  final String? linkedName;
  final String? wsState;

  const ActiveWhatsappInstance({
    required this.instanceId,
    this.linkedNumber,
    this.linkedName,
    this.wsState,
  });
}

class WhatsappApiService {
  final LinkedWhatsappStorage _linkedWhatsappStorage = LinkedWhatsappStorage();

  static String? formatLinkedNumber(String? value) {
    if (value == null) return null;

    final raw = value.trim();
    if (raw.isEmpty) return null;

    var normalized = raw;
    final uri = Uri.tryParse(raw);

    if (uri != null && uri.hasScheme) {
      normalized = uri.pathSegments.isNotEmpty
          ? uri.pathSegments.last
          : (uri.path.isNotEmpty ? uri.path : raw);
    }

    if (normalized.contains('@')) {
      normalized = normalized.split('@').first;
    }

    normalized = normalized.replaceAll(RegExp(r'[^0-9+]'), '');

    if (normalized.startsWith('00')) {
      normalized = '+${normalized.substring(2)}';
    }

    return normalized.isEmpty ? raw : normalized;
  }

  Future<WhatsappPairingSession> requestPairingCode(String phoneNumber) async {
    final accessToken = await ApiClient.requireWaziperAccessToken();
    final cleanedPhone = phoneNumber.replaceAll(RegExp(r'[^0-9]'), '');
    if (cleanedPhone.isEmpty) {
      throw Exception('Valid phone number is required');
    }

    final createResponse = await ApiClient.get('api/create_instance', {
      'access_token': accessToken,
    });

    if (createResponse['status'] != 'success' ||
        createResponse['data'] == null) {
      throw Exception(createResponse['message'] ?? 'Unable to create instance');
    }

    final createData = Map<String, dynamic>.from(createResponse['data'] as Map);
    final instanceId = (createData['instance_id'] ?? '').toString();

    if (instanceId.isEmpty) {
      throw Exception('Instance ID missing from response');
    }

    final pairResponse = await ApiClient.get('get_paircode', {
      'access_token': accessToken,
      'instance_id': instanceId,
      'phone': cleanedPhone,
    });

    String pairCode = '';
    if (pairResponse['status'] == 'success') {
      pairCode = (pairResponse['code'] ?? '').toString();
    }

    final qrResponse = await ApiClient.get('get_qrcode', {
      'access_token': accessToken,
      'instance_id': instanceId,
    });

    String? qrCode;
    if (qrResponse['status'] == 'success') {
      qrCode =
          qrResponse['base64']?.toString() ?? qrResponse['qrcode']?.toString();
    }

    if (pairCode.isEmpty && (qrCode == null || qrCode.isEmpty)) {
      throw Exception(
        pairResponse['message'] ??
            qrResponse['message'] ??
            'Unable to start WhatsApp pairing',
      );
    }

    return WhatsappPairingSession(
      instanceId: instanceId,
      pairCode: pairCode,
      phone: cleanedPhone,
      qrCode: qrCode,
    );
  }

  Future<WhatsappConnectionStatus> getConnectionStatus(
    String instanceId,
  ) async {
    final accessToken = await ApiClient.requireWaziperAccessToken();
    final response = await ApiClient.get('session/health', {
      'access_token': accessToken,
      'instance_id': instanceId,
    });

    if (response['status'] == 'success' && response['health'] != null) {
      final data = Map<String, dynamic>.from(response['health'] as Map);
      return WhatsappConnectionStatus(
        connected: data['healthy'] == true,
        name: data['name']?.toString(),
        wid: data['user']?.toString(),
        avatar: null,
      );
    }

    return const WhatsappConnectionStatus(connected: false);
  }

  Future<ActiveWhatsappInstance?> getActiveInstance() async {
    final accessToken = await ApiClient.requireWaziperAccessToken();
    final response = await ApiClient.get('api/active_instance', {
      'access_token': accessToken,
    });

    if (response['status'] != 'success' || response['data'] == null) {
      return null;
    }

    final data = Map<String, dynamic>.from(response['data'] as Map);
    return ActiveWhatsappInstance(
      instanceId: data['instance_id']?.toString() ?? '',
      linkedNumber: data['wid']?.toString() ?? data['user']?.toString(),
      linkedName: data['name']?.toString(),
      wsState: data['wsState']?.toString(),
    );
  }

  Future<ActiveWhatsappInstance?> getSavedOrActiveInstance() async {
    final accessToken = await ApiClient.requireWaziperAccessToken();
    final savedAccount = await _linkedWhatsappStorage.load();
    if (savedAccount != null && savedAccount.instanceId.isNotEmpty) {
      try {
        final details = await ApiClient.get('instance', {
          'access_token': accessToken,
          'instance_id': savedAccount.instanceId,
        });

        if (details['status'] == 'success' && details['data'] != null) {
          final data = Map<String, dynamic>.from(details['data'] as Map);
          final refreshedInstance = ActiveWhatsappInstance(
            instanceId: savedAccount.instanceId,
            linkedNumber: data['id']?.toString() ?? savedAccount.linkedNumber,
            linkedName: data['name']?.toString() ?? savedAccount.linkedName,
            wsState: 'open',
          );
          await _linkedWhatsappStorage.save(
            LinkedWhatsappAccount(
              instanceId: refreshedInstance.instanceId,
              linkedNumber: refreshedInstance.linkedNumber,
              linkedName: refreshedInstance.linkedName,
            ),
          );
          return refreshedInstance;
        }
      } catch (_) {
        // Ignore stale saved instances and fall through to active-instance lookup.
      }
    }

    try {
      final activeInstance = await getActiveInstance();
      if (activeInstance != null && activeInstance.instanceId.isNotEmpty) {
        await _linkedWhatsappStorage.save(
          LinkedWhatsappAccount(
            instanceId: activeInstance.instanceId,
            linkedNumber: activeInstance.linkedNumber,
            linkedName: activeInstance.linkedName,
          ),
        );
        return activeInstance;
      }
    } catch (_) {
      // Ignore endpoint-level failures and fall through to null.
    }

    if (savedAccount != null && savedAccount.instanceId.isNotEmpty) {
      await _linkedWhatsappStorage.clear();
    }

    return null;
  }

  Future<void> saveLinkedInstance({
    required String instanceId,
    String? linkedNumber,
    String? linkedName,
  }) async {
    await _linkedWhatsappStorage.save(
      LinkedWhatsappAccount(
        instanceId: instanceId,
        linkedNumber: linkedNumber,
        linkedName: linkedName,
      ),
    );
  }

  Future<void> clearLinkedInstance() async {
    await _linkedWhatsappStorage.clear();
  }

  Future<void> cleanupAllInstances() async {
    final accessToken = await ApiClient.requireWaziperAccessToken();
    final response = await ApiClient.post('api/cleanup_instances', {
      'access_token': accessToken,
    });

    if (response['status'] != 'success') {
      throw Exception(
        response['message'] ?? 'Failed to clean WhatsApp instances',
      );
    }

    await _linkedWhatsappStorage.clear();
  }

  Future<void> logoutInstance(String instanceId) async {
    final accessToken = await ApiClient.requireWaziperAccessToken();
    final response = await ApiClient.get('logout', {
      'access_token': accessToken,
      'instance_id': instanceId,
    });

    if (response['status'] != 'success') {
      throw Exception(
        response['message'] ?? 'Failed to logout WhatsApp session',
      );
    }

    await _linkedWhatsappStorage.clear();
  }

  Future<void> reconnectInstance(String instanceId) async {
    final accessToken = await ApiClient.requireWaziperAccessToken();
    final response = await ApiClient.post('api/reconnect', {
      'access_token': accessToken,
      'instance_id': instanceId,
    });

    if (response['status'] != 'success') {
      throw Exception(
        response['message'] ?? 'Failed to reconnect WhatsApp session',
      );
    }
  }

  Future<WhatsappPairingSession> resetInstanceAndRequestPairing(
    String instanceId,
  ) async {
    final accessToken = await ApiClient.requireWaziperAccessToken();
    final response = await ApiClient.post('api/reset_instance', {
      'access_token': accessToken,
      'instance_id': instanceId,
    });

    if (response['status'] != 'success' || response['data'] == null) {
      throw Exception(
        response['message'] ?? 'Failed to reset WhatsApp session',
      );
    }

    final data = Map<String, dynamic>.from(response['data'] as Map);
    final newInstanceId = (data['instance_id'] ?? data['new_instance_id'] ?? '')
        .toString();

    if (newInstanceId.isEmpty) {
      throw Exception('New instance ID missing after reset');
    }

    await _linkedWhatsappStorage.clear();

    return WhatsappPairingSession(
      instanceId: newInstanceId,
      pairCode: '',
      phone: '',
      qrCode: null,
    );
  }

  Future<List<WhatsappGroupModel>> fetchGroups() async {
    final accessToken = await ApiClient.requireWaziperAccessToken();
    final instance =
        await getActiveInstance() ?? await getSavedOrActiveInstance();
    final instanceId = instance?.instanceId ?? '';
    if (instanceId.isEmpty) {
      throw Exception('No active WhatsApp instance found');
    }

    Map<String, dynamic> response;
    try {
      response = await ApiClient.get('get_groups', {
        'access_token': accessToken,
        'instance_id': instanceId,
      });
    } catch (e) {
      final message = e.toString();
      if (message.contains('invalidated')) {
        await _linkedWhatsappStorage.clear();
      }
      rethrow;
    }

    if (response['status'] != 'success') {
      final message =
          response['message']?.toString() ?? 'Failed to fetch groups';
      if (message.contains('invalidated')) {
        await _linkedWhatsappStorage.clear();
      }
      throw Exception(message);
    }

    final rawGroups = (response['data'] as List?) ?? const [];
    return rawGroups
        .whereType<Map>()
        .map(
          (group) =>
              WhatsappGroupModel.fromJson(Map<String, dynamic>.from(group)),
        )
        .where((group) => group.id.isNotEmpty)
        .toList();
  }
}
