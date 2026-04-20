class Validators {
  static String? requiredField(String? value, {String fieldName = "Field"}) {
    if (value == null || value.trim().isEmpty) {
      return "$fieldName is required";
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) return "Email is required";
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!regex.hasMatch(value)) return "Enter a valid email";
    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) return "Phone is required";
    if (value.length < 10) return "Enter a valid phone number";
    return null;
  }
}