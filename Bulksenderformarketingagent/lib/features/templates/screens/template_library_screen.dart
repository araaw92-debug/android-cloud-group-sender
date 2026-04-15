import 'package:autoreply/core/theme/app_colors.dart';
import 'package:autoreply/data/local/template_storage.dart';
import 'package:autoreply/data/models/button_template_model.dart';
import 'package:autoreply/features/templates/screens/create_list_template_screen.dart';
import 'package:autoreply/features/templates/screens/create_template_screen.dart';
import 'package:flutter/material.dart';

class TemplateLibraryScreen extends StatefulWidget {
  const TemplateLibraryScreen({super.key});

  @override
  State<TemplateLibraryScreen> createState() => _TemplateLibraryScreenState();
}

class _TemplateLibraryScreenState extends State<TemplateLibraryScreen> {
  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final templates = TemplateStorage().templates;

    return Scaffold(
      backgroundColor: AppColors.lighterBg,
      appBar: AppBar(
        title: const Text('Template Library', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        centerTitle: true,
      ),
      body: templates.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.speaker_notes_off_rounded, size: 80, color: Colors.grey.shade300),
                  const SizedBox(height: 16),
                  Text('No templates saved', style: TextStyle(color: Colors.grey.shade500, fontSize: 16)),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.78,
              ),
              itemCount: templates.length,
              itemBuilder: (context, index) {
                final t = templates[index];
                return _TemplateCard(
                  template: t,
                  onDelete: () {
                    TemplateStorage().removeTemplate(t.id);
                    _refresh();
                  },
                );
              },
            ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton.extended(
            heroTag: 'list_template_fab',
            onPressed: () async {
              await Navigator.push(context, MaterialPageRoute(builder: (context) => const CreateListTemplateScreen()));
              _refresh();
            },
            backgroundColor: Colors.green,
            icon: const Icon(Icons.list_alt_rounded, color: Colors.white),
            label: const Text('List', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 12),
          FloatingActionButton.extended(
            heroTag: 'button_template_fab',
            onPressed: () async {
              await Navigator.push(context, MaterialPageRoute(builder: (context) => const CreateTemplateScreen()));
              _refresh();
            },
            backgroundColor: AppColors.primaryBlue,
            icon: const Icon(Icons.smart_button_outlined, color: Colors.white),
            label: const Text('Button', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

class _TemplateCard extends StatelessWidget {
  final ButtonTemplateModel template;
  final VoidCallback onDelete;

  const _TemplateCard({required this.template, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final isList = template.templateType == TemplateLibraryType.list;
    final listRows = template.sections.fold<int>(0, (sum, section) => sum + section.rows.length);
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Image or Placeholder
          Container(
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.lightBg,
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
              image: template.imageUrl != null && template.imageUrl!.isNotEmpty
                  ? DecorationImage(image: NetworkImage(template.imageUrl!), fit: BoxFit.cover)
                  : null,
            ),
            child: template.imageUrl == null || template.imageUrl!.isEmpty
                ? const Center(child: Icon(Icons.image_outlined, color: Colors.grey, size: 28))
                : null,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(template.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 3),
                  Flexible(
                    child: Text(template.caption, style: TextStyle(color: Colors.grey.shade600, fontSize: 11), maxLines: 2, overflow: TextOverflow.ellipsis),
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: (isList ? Colors.green : AppColors.primaryBlue).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          isList ? '$listRows Rows' : '${template.buttons.length} Btn',
                          style: TextStyle(
                            color: isList ? Colors.green : AppColors.primaryBlue,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: onDelete,
                        child: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 16),
                      )
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
