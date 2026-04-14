enum ButtonTemplateType { text, link, call, copy }

class TemplateButton {
  final ButtonTemplateType type;
  final String displayText;
  final String? url;
  final String? phoneNumber;
  final String? copyText;

  TemplateButton({
    required this.type,
    required this.displayText,
    this.url,
    this.phoneNumber,
    this.copyText,
  });
}

class ButtonTemplateModel {
  final String id;
  final String name;
  final String title; // Bold top text
  final String caption; // Main text
  final String footer; // Small bottom text
  final String? imageUrl; // Header image URL
  final List<TemplateButton> buttons; // Up to 3

  ButtonTemplateModel({
    required this.id,
    required this.name,
    required this.title,
    required this.caption,
    required this.footer,
    this.imageUrl,
    required this.buttons,
  });
}
