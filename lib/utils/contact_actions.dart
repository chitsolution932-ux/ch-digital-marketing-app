import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/company_data.dart';
import '../theme/app_theme.dart';

/// Direct inquiry & contact actions — strictly zero payment gateways.
class ContactActions {
  static Future<void> openWhatsApp(
    BuildContext context, {
    required String message,
  }) async {
    HapticFeedback.lightImpact();
    final encoded = Uri.encodeComponent(message);
    final uri = Uri.parse(
      'https://wa.me/${CompanyInfo.whatsappDigits}?text=$encoded',
    );
    await _launch(
      context,
      uri,
      fallbackLabel: 'WhatsApp: ${CompanyInfo.phoneDisplay}',
    );
  }

  static Future<void> callOffice(BuildContext context) async {
    HapticFeedback.lightImpact();
    final uri = Uri(scheme: 'tel', path: CompanyInfo.phoneRaw);
    await _launch(
      context,
      uri,
      fallbackLabel: 'Call: ${CompanyInfo.phoneDisplay}',
    );
  }

  static Future<void> sendEmail(
    BuildContext context, {
    required String subject,
    required String body,
  }) async {
    HapticFeedback.lightImpact();
    final uri = Uri(
      scheme: 'mailto',
      path: CompanyInfo.email,
      query:
          'subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}',
    );
    await _launch(
      context,
      uri,
      fallbackLabel: 'Email: ${CompanyInfo.email}',
    );
  }

  static Future<void> openUrl(BuildContext context, String url) async {
    HapticFeedback.selectionClick();
    final uri = Uri.parse(url);
    await _launch(context, uri, fallbackLabel: url);
  }

  static Future<void> _launch(
    BuildContext context,
    Uri uri, {
    required String fallbackLabel,
  }) async {
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        _showFallbackSnack(context, fallbackLabel);
      }
    } catch (_) {
      if (context.mounted) {
        _showFallbackSnack(context, fallbackLabel);
      }
    }
  }

  static void _showFallbackSnack(BuildContext context, String info) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppTheme.bgCardElevated,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: AppTheme.borderGold),
        ),
        content: Row(
          children: [
            const Icon(Icons.info_outline, color: AppTheme.goldPrimary, size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                info,
                style: const TextStyle(color: AppTheme.textPrimary, fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
