String? emailValidator(String? value) {
  if (value == null || value.isEmpty) return 'Email is required';
  final emailRegex = RegExp(r"^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$");
  if (!emailRegex.hasMatch(value)) return 'Invalid email';
  return null;
}

String? passwordValidator(String? value) {
  if (value == null || value.isEmpty) return 'Password is required';
  if (value.length < 6) return 'Password must be at least 6 characters';
  return null;
}

String? nameValidator(String? value) {
  if (value == null || value.isEmpty) return 'Name is required';
  return null;
}
