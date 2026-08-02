import 'package:url_launcher/url_launcher.dart';

class WhatsAppLauncher {
  WhatsAppLauncher._();

  /// Normalizes Egyptian / international numbers to digits for wa.me
  /// (e.g. 01012345678 → 201012345678).
  static String? normalizePhone(String? raw) {
    if (raw == null) return null;
    var digits = raw.replaceAll(RegExp(r'[^\d+]'), '');
    if (digits.startsWith('+')) {
      digits = digits.substring(1);
    }
    if (digits.isEmpty) return null;

    if (digits.startsWith('00')) {
      digits = digits.substring(2);
    }
    if (digits.startsWith('0') && digits.length >= 10) {
      digits = '20${digits.substring(1)}';
    }
    if (digits.length < 10) return null;
    return digits;
  }

  static Uri buildUri({required String message, String? phone}) {
    final normalized = normalizePhone(phone);
    final encoded = Uri.encodeComponent(message);
    if (normalized == null || normalized.isEmpty) {
      return Uri.parse('https://wa.me/?text=$encoded');
    }
    return Uri.parse('https://wa.me/$normalized?text=$encoded');
  }

  static Future<bool> open({required String message, String? phone}) async {
    final uri = buildUri(message: message, phone: phone);
    if (await canLaunchUrl(uri)) {
      return launchUrl(uri, mode: LaunchMode.externalApplication);
    }
    return false;
  }
}
