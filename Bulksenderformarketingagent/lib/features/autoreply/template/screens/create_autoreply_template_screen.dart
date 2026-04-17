import 'package:autoreply/features/autoreply/template/storage/autoreply_template_storage.dart';
import 'package:autoreply/features/templates/screens/create_template_screen.dart';
import 'package:flutter/material.dart';

class CreateAutoReplyTemplateScreen extends StatelessWidget {
  const CreateAutoReplyTemplateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CreateTemplateScreen(
      screenTitle: 'Create AutoReply Template',
      onSaveTemplate: AutoReplyTemplateStorage().addTemplate,
    );
  }
}
