import 'package:autoreply/data/models/button_template_model.dart';
import 'package:autoreply/data/models/contact_group_model.dart';
import 'package:flutter/foundation.dart';

class CampaignDraftModel {
  String name;
  String countryCode;
  ContactGroupModel? selectedGroup;
  
  bool useTemplate;
  ButtonTemplateModel? selectedTemplate;
  String plainMessage;

  int delaySeconds;

  CampaignDraftModel({
    this.name = '',
    this.countryCode = '+91',
    this.selectedGroup,
    this.useTemplate = true,
    this.selectedTemplate,
    this.plainMessage = '',
    this.delaySeconds = 5,
  });

  bool get isStep1Valid => name.trim().isNotEmpty && countryCode.trim().isNotEmpty && selectedGroup != null;
  
  bool get isStep2Valid {
    if (useTemplate) {
      return selectedTemplate != null;
    } else {
      return plainMessage.trim().isNotEmpty;
    }
  }
}
