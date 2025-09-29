class PhoneValidator {
  /// Validate Lao phone number
  /// Accepts numbers like 020xxxxxxxx or 856xxxxxxxx
  static String? validate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Phone number cannot be empty";
    }

    // Remove all non-digit characters
    final cleaned = value.replaceAll(RegExp(r'\D'), '');

    // Lao mobile numbers are usually 8–9 digits after the 0 or country code
    if (cleaned.startsWith('0') && cleaned.length != 9) {
      return "Invalid Lao phone number";
    } else if (cleaned.startsWith('856') && cleaned.length != 11) {
      return "Invalid Lao phone number";
    } else if (!cleaned.startsWith('0') && !cleaned.startsWith('856')) {
      return "Phone number must start with 0 or +856";
    }

    return null; // ✅ valid
  }

  /// Format phone number to E.164 (+856xxxxxxxx)
  static String format(String phone) {
    var cleaned = phone.replaceAll(RegExp(r'\D'), '');

    if (cleaned.startsWith('0')) {
      // remove leading zero and prepend +856
      cleaned = '+856${cleaned.substring(1)}';
    } else if (!cleaned.startsWith('+856')) {
      // prepend +856 if missing
      cleaned = '+856$cleaned';
    } else {
      cleaned = '+$cleaned'; // already has 856...
    }

    return cleaned;
  }
}
