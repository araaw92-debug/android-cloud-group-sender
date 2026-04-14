import 'dart:io';
import 'package:csv/csv.dart';
import 'package:autoreply/data/models/contact_group_model.dart';

class CsvImportService {
  /// Parse CSV file and return list of contacts
  /// Supports multiple formats:
  /// 1. Name, Phone Number
  /// 2. Phone Number only
  /// 3. Any column containing phone numbers
  static Future<List<ContactModel>> importFromCsv(File file) async {
    try {
      final input = await file.readAsString();
      final fields = const CsvToListConverter().convert(input);
      
      if (fields.isEmpty) {
        throw Exception('CSV file is empty');
      }

      List<ContactModel> contacts = [];
      int startIndex = 0;

      // Detect if first row is header
      if (fields.isNotEmpty && fields[0].isNotEmpty) {
        bool isHeader = _isHeaderRow(fields[0]);
        if (isHeader) {
          startIndex = 1;
        }
      }

      // Parse contacts
      for (int i = startIndex; i < fields.length; i++) {
        final row = fields[i];
        
        if (row.isEmpty) continue;
        
        // Try to extract phone number and name from row
        final contact = _extractContactFromRow(row);
        if (contact != null) {
          contacts.add(contact);
        }
      }

      return contacts;
    } catch (e) {
      throw Exception('Failed to parse CSV: $e');
    }
  }

  /// Check if a row is likely a header row
  static bool _isHeaderRow(List<dynamic> row) {
    for (var cell in row) {
      String cellStr = cell.toString().toLowerCase().trim();
      // Common header keywords
      if (cellStr.contains('name') || 
          cellStr.contains('phone') || 
          cellStr.contains('number') ||
          cellStr.contains('mobile') ||
          cellStr.contains('contact')) {
        return true;
      }
    }
    return false;
  }

  /// Extract contact from a row (flexible format detection)
  static ContactModel? _extractContactFromRow(List<dynamic> row) {
    String? name;
    String? number;

    // Try to find phone number in any column
    for (int i = 0; i < row.length; i++) {
      String cellValue = row[i].toString().trim();
      
      // Check if this cell looks like a phone number
      String normalized = cellValue.replaceAll(RegExp(r'[^\d+]'), '');
      
      if (normalized.length >= 8 && _looksLikePhoneNumber(cellValue)) {
        number = normalized;
        
        // If we found a number, try to find name in other columns
        for (int j = 0; j < row.length; j++) {
          if (j != i) {
            String possibleName = row[j].toString().trim();
            // Check if this looks like a name (not a number)
            if (possibleName.isNotEmpty && !_looksLikePhoneNumber(possibleName)) {
              name = possibleName;
              break;
            }
          }
        }
        
        // If no name found, generate one from number
        if (name == null || name.isEmpty) {
          name = 'Contact ${number.substring(number.length > 4 ? number.length - 4 : 0)}';
        }
        
        break;
      }
    }

    // Return contact if valid number found
    if (number != null && number.length >= 8) {
      return ContactModel(
        name: name ?? 'Unknown',
        number: number,
      );
    }

    return null;
  }

  /// Check if a string looks like a phone number
  static bool _looksLikePhoneNumber(String value) {
    // Remove common phone number characters
    String cleaned = value.replaceAll(RegExp(r'[\s\-\(\)\+]'), '');
    
    // Check if mostly digits
    int digitCount = cleaned.replaceAll(RegExp(r'[^\d]'), '').length;
    
    // At least 70% digits and minimum 8 digits
    return digitCount >= 8 && (digitCount / cleaned.length) >= 0.7;
  }

  /// Validate CSV file format
  static Future<bool> validateCsvFile(File file) async {
    try {
      final input = await file.readAsString();
      final fields = const CsvToListConverter().convert(input);
      
      // Check if file has at least one row with 2 columns
      return fields.isNotEmpty && fields.any((row) => row.length >= 2);
    } catch (e) {
      return false;
    }
  }
}
