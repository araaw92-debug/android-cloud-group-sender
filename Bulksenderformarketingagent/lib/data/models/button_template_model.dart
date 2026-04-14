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

  Map<String, dynamic> toJson() {
    return {
      'type': type.name,
      'displayText': displayText,
      'url': url,
      'phoneNumber': phoneNumber,
      'copyText': copyText,
    };
  }

  factory TemplateButton.fromJson(Map<String, dynamic> json) {
    final typeName = json['type']?.toString() ?? ButtonTemplateType.text.name;
    final type = ButtonTemplateType.values.firstWhere(
      (value) => value.name == typeName,
      orElse: () => ButtonTemplateType.text,
    );

    return TemplateButton(
      type: type,
      displayText: json['displayText']?.toString() ?? '',
      url: json['url']?.toString(),
      phoneNumber: json['phoneNumber']?.toString(),
      copyText: json['copyText']?.toString(),
    );
  }
}

class ButtonTemplateModel {
  final String id;
  final String? serverId;
  final String name;
  final String title; // Bold top text
  final String caption; // Main text
  final String footer; // Small bottom text
  final String? imageUrl; // Header image URL
  final List<TemplateButton> buttons; // Up to 3

  ButtonTemplateModel({
    required this.id,
    this.serverId,
    required this.name,
    required this.title,
    required this.caption,
    required this.footer,
    this.imageUrl,
    required this.buttons,
  });

  ButtonTemplateModel copyWith({
    String? id,
    String? serverId,
    String? name,
    String? title,
    String? caption,
    String? footer,
    String? imageUrl,
    List<TemplateButton>? buttons,
  }) {
    return ButtonTemplateModel(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      name: name ?? this.name,
      title: title ?? this.title,
      caption: caption ?? this.caption,
      footer: footer ?? this.footer,
      imageUrl: imageUrl ?? this.imageUrl,
      buttons: buttons ?? this.buttons,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'serverId': serverId,
      'name': name,
      'title': title,
      'caption': caption,
      'footer': footer,
      'imageUrl': imageUrl,
      'buttons': buttons.map((button) => button.toJson()).toList(),
    };
  }

  factory ButtonTemplateModel.fromJson(Map<String, dynamic> json) {
    return ButtonTemplateModel(
      id: json['id']?.toString() ?? '',
      serverId: json['serverId']?.toString(),
      name: json['name']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      caption: json['caption']?.toString() ?? '',
      footer: json['footer']?.toString() ?? '',
      imageUrl: json['imageUrl']?.toString(),
      buttons: ((json['buttons'] as List?) ?? [])
          .whereType<Map>()
          .map((button) => TemplateButton.fromJson(Map<String, dynamic>.from(button)))
          .toList(),
    );
  }
}
