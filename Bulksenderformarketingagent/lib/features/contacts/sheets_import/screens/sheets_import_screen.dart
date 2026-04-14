import 'package:autoreply/core/theme/app_colors.dart';
import 'package:autoreply/data/local/contact_storage.dart';
import 'package:autoreply/data/models/contact_group_model.dart';
import 'package:autoreply/features/sync/services/server_sync_service.dart';
import 'package:autoreply/features/contacts/sheets_import/services/sheets_import_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class SheetsImportScreen extends StatefulWidget {
  const SheetsImportScreen({super.key});

  @override
  State<SheetsImportScreen> createState() => _SheetsImportScreenState();
}

class _SheetsImportScreenState extends State<SheetsImportScreen> {
  final _syncService = ServerSyncService();
  final _urlController = TextEditingController();
  final _groupNameController = TextEditingController();
  List<ContactModel>? _previewContacts;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _urlController.dispose();
    _groupNameController.dispose();
    super.dispose();
  }

  Future<void> _pasteFromClipboard() async {
    final clipboardData = await Clipboard.getData('text/plain');
    if (clipboardData != null && clipboardData.text != null) {
      _urlController.text = clipboardData.text!;
    }
  }

  Future<void> _fetchContacts() async {
    final url = _urlController.text.trim();
    
    if (url.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter a Google Sheets URL';
      });
      return;
    }

    if (!SheetsImportService.isValidSheetsUrl(url)) {
      setState(() {
        _errorMessage = 'Invalid Google Sheets URL. Please provide a valid link.';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _previewContacts = null;
    });

    try {
      print('🚀 Starting import process...');
      final contacts = await SheetsImportService.importFromSheetsUrl(url);
      
      if (contacts.isEmpty) {
        setState(() {
          _errorMessage = 'No valid contacts found in the sheet. Make sure it has Name and Phone columns.';
          _isLoading = false;
        });
        return;
      }

      setState(() {
        _previewContacts = contacts;
        _isLoading = false;
      });
      
      print('✅ Import successful: ${contacts.length} contacts');
    } catch (e) {
      print('❌ Import failed: $e');
      setState(() {
        _errorMessage = _formatErrorMessage(e.toString());
        _isLoading = false;
      });
    }
  }

  String _formatErrorMessage(String error) {
    if (error.contains('No internet connection')) {
      return '🌐 No internet connection\nPlease check your network and try again.';
    } else if (error.contains('timeout')) {
      return '⏱️ Request timeout\nPlease check your internet speed and try again.';
    } else if (error.contains('Status: 403') || error.contains('Status: 401')) {
      return '🔒 Access denied\nMake sure the sheet is shared publicly:\n1. Click Share\n2. Change to "Anyone with the link"\n3. Set to "Viewer"';
    } else if (error.contains('Status: 404')) {
      return '❌ Sheet not found\nPlease check the URL and try again.';
    } else if (error.contains('Invalid Google Sheets URL')) {
      return '🔗 Invalid URL\nPlease provide a valid Google Sheets link.';
    } else if (error.contains('Sheet is empty')) {
      return '📄 Sheet is empty\nPlease add contacts to your sheet.';
    }
    return '❌ Error: ${error.replaceAll('Exception: ', '')}';
  }

  Future<void> _importContacts() async {
    if (_previewContacts == null || _previewContacts!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No contacts to import')),
      );
      return;
    }

    final groupName = _groupNameController.text.trim();
    if (groupName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a group name')),
      );
      return;
    }

    final newGroup = ContactGroupModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: groupName,
      contacts: _previewContacts!,
      createdAt: DateTime.now(),
      source: 'Google Sheets',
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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Successfully imported ${_previewContacts!.length} contacts!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    }
  }

  Future<void> _openHelpGuide() async {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('How to Share Google Sheet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Follow these steps:', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              _buildStep('1', 'Open your Google Sheet'),
              _buildStep('2', 'Click "Share" button (top-right)'),
              _buildStep('3', 'Change to "Anyone with the link"'),
              _buildStep('4', 'Set permission to "Viewer"'),
              _buildStep('5', 'Click "Copy link"'),
              _buildStep('6', 'Paste the link here'),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.amber.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.amber.shade200),
                ),
                child: Row(
                  children: [
                    Icon(Icons.lightbulb_outline, color: Colors.amber.shade700, size: 20),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Sheet format: Name, Phone Number (or just phone numbers)',
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Got it!'),
          ),
        ],
      ),
    );
  }

  Widget _buildStep(String number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.green.shade100,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: TextStyle(
                  color: Colors.green.shade700,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lighterBg,
      appBar: AppBar(
        title: const Text('Import from Google Sheets', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0.5,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: _openHelpGuide,
            tooltip: 'How to use',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Instructions Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.green.shade700),
                      const SizedBox(width: 8),
                      Text(
                        'Google Sheets Import',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.green.shade900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Import contacts directly from Google Sheets:\n'
                    '• Sheet must be shared (Anyone with link)\n'
                    '• Supports Name + Phone or Phone only\n'
                    '• Real-time sync from your sheet\n'
                    '• No file download needed\n\n'
                    '💡 Tip: Click help icon (?) for sharing guide',
                    style: TextStyle(color: Colors.green.shade800, fontSize: 13),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // URL Input
            TextField(
              controller: _urlController,
              decoration: InputDecoration(
                labelText: 'Google Sheets URL',
                hintText: 'Paste your Google Sheets link here',
                prefixIcon: const Icon(Icons.link),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.content_paste),
                  onPressed: _pasteFromClipboard,
                  tooltip: 'Paste from clipboard',
                ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.white,
              ),
              maxLines: 2,
            ),

            const SizedBox(height: 16),

            // Fetch Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isLoading ? null : _fetchContacts,
                icon: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : const Icon(Icons.cloud_download_rounded),
                label: Text(_isLoading ? 'Fetching...' : 'Fetch Contacts'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),

            if (_errorMessage != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.error_outline, color: Colors.red.shade700),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _errorMessage!,
                            style: TextStyle(color: Colors.red.shade900, fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                    if (_errorMessage!.contains('shared publicly')) ...[
                      const SizedBox(height: 12),
                      ElevatedButton.icon(
                        onPressed: _openHelpGuide,
                        icon: const Icon(Icons.help_outline, size: 16),
                        label: const Text('How to Share', style: TextStyle(fontSize: 12)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade100,
                          foregroundColor: Colors.red.shade900,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          minimumSize: const Size(0, 0),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],

            if (_previewContacts != null) ...[
              const SizedBox(height: 24),
              
              // Group Name Input
              TextField(
                controller: _groupNameController,
                decoration: InputDecoration(
                  labelText: 'Group Name',
                  hintText: 'Enter a name for this contact group',
                  prefixIcon: const Icon(Icons.group_rounded),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              const SizedBox(height: 24),

              // Preview Section
              Text(
                'Preview (${_previewContacts!.length} contacts)',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Color(0xFF2C3E50),
                ),
              ),
              const SizedBox(height: 12),

              Container(
                constraints: const BoxConstraints(maxHeight: 300),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: _previewContacts!.length > 50 ? 50 : _previewContacts!.length,
                  separatorBuilder: (_, __) => Divider(height: 1, color: Colors.grey.shade200),
                  itemBuilder: (context, index) {
                    final contact = _previewContacts![index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.green.shade100,
                        child: Text(
                          contact.name[0].toUpperCase(),
                          style: TextStyle(color: Colors.green.shade700, fontWeight: FontWeight.bold),
                        ),
                      ),
                      title: Text(contact.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(contact.number, style: TextStyle(color: Colors.grey.shade600)),
                    );
                  },
                ),
              ),

              if (_previewContacts!.length > 50)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    'Showing first 50 contacts. Total: ${_previewContacts!.length}',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                ),

              const SizedBox(height: 24),

              // Import Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _importContacts,
                  icon: const Icon(Icons.check_circle_rounded),
                  label: const Text('Import Contacts'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ],

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
