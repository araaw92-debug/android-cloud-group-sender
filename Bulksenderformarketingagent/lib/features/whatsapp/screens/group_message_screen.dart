import 'package:autoreply/core/theme/app_colors.dart';
import 'package:autoreply/features/subscription/services/subscription_service.dart';
import 'package:autoreply/features/sync/services/server_sync_service.dart';
import 'package:autoreply/features/whatsapp/models/whatsapp_group_model.dart';
import 'package:autoreply/features/whatsapp/services/whatsapp_api_service.dart';
import 'package:flutter/material.dart';

class GroupMessageScreen extends StatefulWidget {
  const GroupMessageScreen({super.key});

  @override
  State<GroupMessageScreen> createState() => _GroupMessageScreenState();
}

class _GroupMessageScreenState extends State<GroupMessageScreen> {
  final WhatsappApiService _api = WhatsappApiService();
  final ServerSyncService _syncService = ServerSyncService();
  final SubscriptionService _subscriptionService = SubscriptionService.instance;
  final TextEditingController _messageCtrl = TextEditingController();

  List<WhatsappGroupModel> _groups = [];
  WhatsappGroupModel? _selectedGroup;
  bool _isLoading = true;
  bool _isSending = false;
  String _search = '';

  @override
  void initState() {
    super.initState();
    _loadGroups();
  }

  @override
  void dispose() {
    _messageCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadGroups() async {
    setState(() => _isLoading = true);
    try {
      final groups = await _api.fetchGroups();
      if (!mounted) return;
      final selectableGroups = groups.where((group) => group.isSelectable).toList();
      setState(() {
        _groups = groups;
        _selectedGroup = selectableGroups.isNotEmpty ? selectableGroups.first : null;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load groups: $e')),
      );
    }
  }

  Future<void> _sendMessage() async {
    final group = _selectedGroup;
    final message = _messageCtrl.text.trim();

    if (group == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Select a group first')),
      );
      return;
    }

    if (!group.isSelectable) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('This admin-only group cannot be used from your account')),
      );
      return;
    }

    if (message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Write a message first')),
      );
      return;
    }

    try {
      await _subscriptionService.ensurePremiumAccess(
        message: 'This is a premium feature. Free users can view groups but cannot send messages in groups.',
      );
    } on SubscriptionAccessException catch (e) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message)),
      );
      return;
    }

    setState(() => _isSending = true);
    try {
      final instanceId = await _syncService.getActiveInstanceId();
      await _syncService.sendMessage(
        instanceId: instanceId,
        number: group.id,
        message: message,
      );
      await _subscriptionService.recordSuccessfulSend(1);

      if (!mounted) return;
      _messageCtrl.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Message sent to ${group.name}'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Send failed: $e'), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) {
        setState(() => _isSending = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final subscription = _subscriptionService.currentUserNotifier.value;
    final isPremiumUser = subscription?.isPremium ?? false;
    final filteredGroups = _groups.where((group) {
      final q = _search.toLowerCase();
      return group.name.toLowerCase().contains(q) ||
          group.description.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Group Message', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        actions: [
          IconButton(
            onPressed: _isLoading ? null : _loadGroups,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) => setState(() => _search = value),
              decoration: InputDecoration(
                hintText: 'Search groups',
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : filteredGroups.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.groups_rounded, size: 72, color: Colors.grey.shade300),
                              const SizedBox(height: 12),
                              Text(
                                'No groups found',
                                style: TextStyle(fontSize: 18, color: Colors.grey.shade600, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Groups endpoint cache based hai. WhatsApp par group activity ke baad refresh karke dubara try karo.',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.grey.shade500),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: filteredGroups.length,
                        itemBuilder: (context, index) {
                          final group = filteredGroups[index];
                          final selected = _selectedGroup?.id == group.id;
                          final selectable = group.isSelectable;
                          return GestureDetector(
                            onTap: selectable ? () => setState(() => _selectedGroup = group) : null,
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: !selectable
                                    ? Colors.grey.shade100
                                    : selected
                                        ? AppColors.primaryBlue.withValues(alpha: 0.08)
                                        : Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: !selectable
                                      ? Colors.grey.shade300
                                      : selected
                                          ? AppColors.primaryBlue
                                          : Colors.grey.shade300,
                                  width: selected ? 1.6 : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: (!selectable
                                              ? Colors.grey
                                              : (selected ? AppColors.primaryBlue : Colors.green))
                                          .withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Icon(
                                      Icons.groups_rounded,
                                      color: !selectable
                                          ? Colors.grey
                                          : selected
                                              ? AppColors.primaryBlue
                                              : Colors.green,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          group.name,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                            color: selectable ? Colors.black87 : Colors.grey,
                                          ),
                                        ),
                                        if (group.description.isNotEmpty)
                                          Padding(
                                            padding: const EdgeInsets.only(top: 3),
                                            child: Text(
                                              group.description,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: selectable ? Colors.grey.shade600 : Colors.grey.shade500,
                                              ),
                                            ),
                                          ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '${group.participantCount} members',
                                          style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                                        ),
                                        if (group.announce || group.isCommunity || group.isCommunityAnnounce)
                                          Padding(
                                            padding: const EdgeInsets.only(top: 4),
                                            child: Wrap(
                                              spacing: 6,
                                              children: [
                                                if (group.announce)
                                                  _TypePill(
                                                    label: group.userIsAdmin ? 'Admin Only' : 'Read Only',
                                                    color: group.userIsAdmin ? Colors.blue : Colors.redAccent,
                                                  ),
                                                if (group.isCommunity)
                                                  _TypePill(
                                                    label: 'Community',
                                                    color: Colors.deepPurple,
                                                  ),
                                                if (group.isCommunityAnnounce)
                                                  _TypePill(
                                                    label: 'Announcement',
                                                    color: Colors.orange,
                                                  ),
                                              ],
                                            ),
                                          ),
                                        if (group.announce && !group.userIsAdmin)
                                          Padding(
                                            padding: const EdgeInsets.only(top: 4),
                                            child: Text(
                                              'Only admins can send here',
                                              style: TextStyle(fontSize: 11, color: Colors.red.shade400),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  if (selected && selectable)
                                    const Icon(Icons.check_circle_rounded, color: AppColors.primaryBlue),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  if (!isPremiumUser)
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.orange.shade200),
                      ),
                      child: const Text(
                        'Free users can view groups only. Upgrade to premium to send messages in groups.',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  if (_selectedGroup != null)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          'Selected: ${_selectedGroup!.name}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  TextField(
                    controller: _messageCtrl,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: 'Write message for selected group',
                      filled: true,
                      fillColor: const Color(0xFFF8F9FB),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      onPressed: (!isPremiumUser || _isSending) ? null : _sendMessage,
                      icon: _isSending
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                            )
                          : const Icon(Icons.send_rounded),
                      label: Text(
                        !isPremiumUser
                            ? 'Premium Required'
                            : _isSending
                                ? 'Sending...'
                                : 'Send to Group',
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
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

class _TypePill extends StatelessWidget {
  final String label;
  final Color color;

  const _TypePill({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}
