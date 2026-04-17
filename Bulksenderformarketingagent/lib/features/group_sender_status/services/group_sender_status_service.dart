import 'package:autoreply/core/network/api_client.dart';
import 'package:autoreply/features/group_sender_status/models/group_sender_status_models.dart';

class GroupSenderStatusService {
  Future<void> saveGroupSenderStatus(Map<String, dynamic> payload) async {
    final response = await ApiClient.postToAdmin(
      'admin_api/save_group_sender_status',
      {
        'api_key': ApiClient.adminApiKey,
        ...payload,
      },
    );

    if (response['status'] != 'success') {
      throw Exception(response['message'] ?? 'Failed to save group sender status');
    }
  }

  Future<List<GroupSenderStatusSummary>> fetchGroupSenderStatuses() async {
    final accessToken = await ApiClient.requireWaziperAccessToken();
    final response = await ApiClient.postToAdmin(
      'admin_api/list_group_sender_status',
      {
        'api_key': ApiClient.adminApiKey,
        'access_token': accessToken,
      },
    );

    if (response['status'] != 'success') {
      throw Exception(response['message'] ?? 'Failed to fetch group sender statuses');
    }

    return ((response['data'] as List?) ?? const [])
        .whereType<Map>()
        .map(
          (item) => GroupSenderStatusSummary.fromJson(
            Map<String, dynamic>.from(item),
          ),
        )
        .toList();
  }

  Future<GroupSenderStatusDetail> fetchGroupSenderStatusDetail(String id) async {
    final accessToken = await ApiClient.requireWaziperAccessToken();
    final response = await ApiClient.postToAdmin(
      'admin_api/get_group_sender_status_detail',
      {
        'api_key': ApiClient.adminApiKey,
        'access_token': accessToken,
        'id': id,
      },
    );

    if (response['status'] != 'success') {
      throw Exception(response['message'] ?? 'Failed to fetch group sender details');
    }

    return GroupSenderStatusDetail.fromJson(
      Map<String, dynamic>.from((response['data'] as Map?) ?? const {}),
    );
  }
}
