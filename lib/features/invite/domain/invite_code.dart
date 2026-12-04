/// Rules for the six-character invite code (letters and digits, shown as XXX-XXX).
abstract final class InviteCode {
  static const int length = 6;

  /// Strips anything that is not a letter or digit and upper-cases the rest.
  static String clean(String raw) =>
      raw.replaceAll(RegExp(r'[^A-Za-z0-9]'), '').toUpperCase();

  static bool isComplete(String raw) => clean(raw).length == length;
}
