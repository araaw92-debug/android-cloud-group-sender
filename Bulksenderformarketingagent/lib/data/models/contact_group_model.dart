class ContactModel {
  final String name;
  final String number; // Must be normalized WhatsApp format if possible

  ContactModel({
    required this.name,
    required this.number,
  });
}

class ContactGroupModel {
  final String id;
  final String name;
  final List<ContactModel> contacts;
  final DateTime createdAt;
  final String source; // e.g. "Phone", "CSV", "Text"

  ContactGroupModel({
    required this.id,
    required this.name,
    required this.contacts,
    required this.createdAt,
    required this.source,
  });
}
