import 'package:autoreply/features/autoreply/template/storage/autoreply_template_storage.dart';
import 'package:autoreply/features/templates/screens/create_list_template_screen.dart';
import 'package:flutter/material.dart';

class CreateAutoReplyListTemplateScreen extends StatelessWidget {
  const CreateAutoReplyListTemplateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CreateListTemplateScreen(
      screenTitle: 'Create AutoReply List Template',
      onSaveTemplate: AutoReplyTemplateStorage().addTemplate,
    );
  }
}
