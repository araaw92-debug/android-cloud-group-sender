import 'package:autoreply/core/theme/app_colors.dart';
import 'package:autoreply/data/local/contact_storage.dart';
import 'package:autoreply/data/models/contact_group_model.dart';
import 'package:autoreply/features/sync/services/server_sync_service.dart';
import 'package:autoreply/features/contacts/csv_import/screens/csv_import_screen.dart';
import 'package:autoreply/features/contacts/vcf_import/screens/vcf_import_screen.dart';
import 'package:autoreply/features/contacts/sheets_import/screens/sheets_import_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:permission_handler/permission_handler.dart';

class ContactGroupsScreen extends StatefulWidget {
  const ContactGroupsScreen({super.key});

  @override
  State<ContactGroupsScreen> createState() => _ContactGroupsScreenState();
}

class _ContactGroupsScreenState extends State<ContactGroupsScreen> {
  final _syncService = ServerSyncService();
  void _refresh() => setState(() {});

  Future<void> _handleCsvImport() async {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CsvImportScreen()),
    ).then((_) => _refresh());
  }

  Future<void> _handleVcfImport() async {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const VcfImportScreen()),
    ).then((_) => _refresh());
  }

  Future<void> _handleSheetsImport() async {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SheetsImportScreen()),
    ).then((_) => _refresh());
  }

  Future<void> _handlePhoneImport() async {
    // 1. Show Name Dialog
    final groupName = await _showGroupNameDialog();
    if (groupName == null || groupName.isEmpty) return;

    // 2. Request Permission
    final status = await Permission.contacts.request();
    if (!status.isGranted) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Contacts permission is required')),
        );
      }
      return;
    }

    if (mounted) {
      _showLoadingDialog();
    }

    // 3. Fetch Contacts
    List<Contact> phoneContacts = await FlutterContacts.getAll(properties: {ContactProperty.phone});
    
    // Parse to our Model, checking for numbers
    List<ContactModel> extracted = [];
    for (var contact in phoneContacts) {
      if (contact.phones.isNotEmpty) {
        // Find best number
        String num = contact.phones.first.number;
        // Basic normalization (removing spaces, dashes)
        num = num.replaceAll(RegExp(r'[^\d+]'), '');
        
        extracted.add(ContactModel(
          name: contact.displayName ?? 'Unknown',
          number: num,
        ));
      }
    }

    // 4. Save to Storage
    final newGroup = ContactGroupModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: groupName,
      contacts: extracted,
      createdAt: DateTime.now(),
      source: 'Phone',
    );
    ContactStorage().addGroup(newGroup);

    try {
      final serverId = await _syncService.syncContactGroup(newGroup);
      if (serverId != null) {
        ContactStorage().addGroup(newGroup.copyWith(serverId: serverId.toString()));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Contacts imported locally, server sync failed: $e'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    }

    if (mounted) {
      Navigator.pop(context); // Close loading dialog
      _refresh();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Imported ${extracted.length} contacts!'), backgroundColor: Colors.green),
      );
    }
  }

  Future<String?> _showGroupNameDialog() {
    final ctrl = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New Contact Group', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        content: TextField(
          controller: ctrl,
          decoration: InputDecoration(
            hintText: 'Enter group name',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              foregroundColor: Colors.white,
            ),
            child: const Text('Import'),
          ),
        ],
      ),
    );
  }

  void _showLoadingDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => const Center(
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('Extracting Contacts...'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final groups = ContactStorage().groups;

    return Scaffold(
      backgroundColor: AppColors.lighterBg,
      appBar: AppBar(
        title: const Text('Contact Groups', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0.5,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Import Sources Container ──
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.grey.shade200),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Import Contacts From', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF2C3E50))),
                  const SizedBox(height: 20),
                  
                  // Horizontal Scrollable Icons
                  SizedBox(
                    height: 100,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _ImportIcon(icon: Icons.description_rounded, label: 'CSV', color: Colors.purple, onTap: _handleCsvImport),
                        const SizedBox(width: 16),
                        _ImportIcon(icon: Icons.insert_drive_file_rounded, label: 'VCF', color: Colors.blue, onTap: _handleVcfImport),
                        const SizedBox(width: 16),
                        _ImportIcon(icon: Icons.grid_on_rounded, label: 'Sheets', color: Colors.green, onTap: _handleSheetsImport),
                        const SizedBox(width: 16),
                        _ImportIcon(icon: Icons.paste_rounded, label: 'Text', color: Colors.orange, onTap: () {}),
                        const SizedBox(width: 16),
                        _ImportIcon(icon: Icons.contacts_rounded, label: 'Phone', color: Colors.teal, onTap: _handlePhoneImport),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // ── My Lists ──
            const Text('My Lists', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF2C3E50))),
            const SizedBox(height: 16),

            if (groups.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 40),
                child: Center(
                  child: Column(
                    children: [
                      Icon(Icons.folder_open_rounded, size: 60, color: Colors.grey.shade300),
                      const SizedBox(height: 12),
                      Text('No contact groups yet', style: TextStyle(color: Colors.grey.shade500)),
                    ],
                  ),
                ),
              )
            else
              ...groups.map((g) => _GroupCard(group: g, onDelete: () { ContactStorage().removeGroup(g.id); _refresh(); })),
              
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class _ImportIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ImportIcon({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.1),
              boxShadow: [
                BoxShadow(color: color.withValues(alpha: 0.2), blurRadius: 15, spreadRadius: 1),
              ],
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Color(0xFF555A6E))),
        ],
      ),
    );
  }
}

class _GroupCard extends StatelessWidget {
  final ContactGroupModel group;
  final VoidCallback onDelete;
  
  const _GroupCard({required this.group, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          // Icon Avatar
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.blueAccent.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.group_rounded, color: Colors.blueAccent),
          ),
          const SizedBox(width: 16),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(group.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text('${group.contacts.length} contacts', style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
              ],
            ),
          ),
          // Actions
          IconButton(
            icon: const Icon(Icons.person_add_alt_1_rounded, color: Colors.blueAccent),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.download_rounded, color: Colors.deepPurpleAccent),
            onPressed: () {},
          ),
          PopupMenuButton(
            icon: const Icon(Icons.more_vert_rounded, color: Colors.grey),
            itemBuilder: (ctx) => [
              const PopupMenuItem(value: 'delete', child: Text('Delete Group', style: TextStyle(color: Colors.red))),
            ],
            onSelected: (val) {
              if (val == 'delete') onDelete();
            },
          ),
        ],
      ),
    );
  }
}
