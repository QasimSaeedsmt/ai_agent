extension StringExtensions on String {
  bool get isEmail => RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(this);
  bool get isNotEmptyOrNull => trim().isNotEmpty;
}
