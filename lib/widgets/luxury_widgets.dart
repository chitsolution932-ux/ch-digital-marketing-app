import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../data/company_data.dart';
import '../theme/app_theme.dart';
import '../utils/contact_actions.dart';

class GoldPillBadge extends StatelessWidget {
  final String text;
  final IconData? icon;

  const GoldPillBadge({super.key, required this.text, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.goldSubtle,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppTheme.borderGold),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: AppTheme.goldChampagne),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              text.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppTheme.goldChampagne,
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class GoldGradientButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onPressed;
  final bool fullWidth;
  final EdgeInsetsGeometry padding;

  const GoldGradientButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.fullWidth = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: fullWidth ? double.infinity : null,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: AppTheme.goldGradient,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: Color(0x38C9A45C),
              blurRadius: 18,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () {
              HapticFeedback.lightImpact();
              onPressed();
            },
            child: Padding(
              padding: padding,
              child: Row(
                mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 18, color: const Color(0xFF0A0A10)),
                    const SizedBox(width: 8),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF0A0A10),
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class OutlineGoldButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onPressed;
  final bool fullWidth;

  const OutlineGoldButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: fullWidth ? double.infinity : null,
      child: OutlinedButton(
        onPressed: () {
          HapticFeedback.selectionClick();
          onPressed();
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: AppTheme.goldChampagne,
          side: const BorderSide(color: AppTheme.borderGold, width: 1.2),
          backgroundColor: const Color(0x14C9A45C),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Row(
          mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 18, color: AppTheme.goldChampagne),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                eyebrow.toUpperCase(),
                style: const TextStyle(
                  color: AppTheme.goldPrimary,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              foregroundColor: AppTheme.goldChampagne,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  actionLabel!,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_forward_rounded, size: 15),
              ],
            ),
          ),
      ],
    );
  }
}

class LuxuryCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool highlightBorder;
  final VoidCallback? onTap;

  const LuxuryCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.highlightBorder = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppTheme.cardGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: highlightBorder ? AppTheme.goldPrimary : AppTheme.borderGold,
          width: highlightBorder ? 1.5 : 1,
        ),
        boxShadow: highlightBorder
            ? const [
                BoxShadow(
                  color: Color(0x22C9A45C),
                  blurRadius: 24,
                  offset: Offset(0, 8),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// Reusable Strategy Call / Project Inquiry Modal (No Payment Gateway — Direct WhatsApp/Email)
Future<void> showStrategyCallSheet(
  BuildContext context, {
  String initialInterest = 'Mobile App Development (Android & iOS)',
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => _StrategyCallSheet(initialInterest: initialInterest),
  );
}

class _StrategyCallSheet extends StatefulWidget {
  final String initialInterest;

  const _StrategyCallSheet({required this.initialInterest});

  @override
  State<_StrategyCallSheet> createState() => _StrategyCallSheetState();
}

class _StrategyCallSheetState extends State<_StrategyCallSheet> {
  final _nameController = TextEditingController();
  final _businessController = TextEditingController();
  final _notesController = TextEditingController();
  late String _selectedService;

  static const List<String> _options = [
    'Mobile App Development (Android & iOS)',
    'Website Design & Development',
    'Digital Marketing & SEO',
    'Social Media & 4K Reels',
    'Google Ads / Performance Marketing',
    'Complete Brand + App Package',
  ];

  @override
  void initState() {
    super.initState();
    _selectedService = _options.contains(widget.initialInterest)
        ? widget.initialInterest
        : _options.first;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _businessController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String _composeMessage() {
    final name = _nameController.text.trim();
    final biz = _businessController.text.trim();
    final notes = _notesController.text.trim();
    final buf = StringBuffer();
    buf.writeln('Hello CH Digital Marketing Team! 👋');
    buf.writeln('I am reaching out via the CH Digital Official App.');
    buf.writeln('');
    buf.writeln('• Service Interested: $_selectedService');
    if (name.isNotEmpty) buf.writeln('• Name: $name');
    if (biz.isNotEmpty) buf.writeln('• Business / Brand: $biz');
    if (notes.isNotEmpty) buf.writeln('• Project Idea: $notes');
    buf.writeln('');
    buf.writeln('Please schedule a free strategy call.');
    return buf.toString();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    return Container(
      margin: EdgeInsets.only(top: 40, bottom: bottomInset),
      decoration: const BoxDecoration(
        color: AppTheme.bgSurface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        border: Border(
          top: BorderSide(color: AppTheme.goldPrimary, width: 1.2),
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.borderGold,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            ),
            const SizedBox(height: 18),
            const GoldPillBadge(
              text: 'Free Strategy Consultation',
              icon: Icons.verified_rounded,
            ),
            const SizedBox(height: 10),
            const Text(
              "Let's Build Something Iconic",
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'No upfront payment required. Share your idea and our Jaipur team will respond within 24 hours.',
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 13.5,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'WHAT CAN WE BUILD FOR YOU?',
              style: TextStyle(
                color: AppTheme.goldPrimary,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _options.map((opt) {
                final selected = opt == _selectedService;
                return ChoiceChip(
                  label: Text(
                    opt,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: selected
                          ? const Color(0xFF0A0A10)
                          : AppTheme.textPrimary,
                    ),
                  ),
                  selected: selected,
                  selectedColor: AppTheme.goldPrimary,
                  backgroundColor: AppTheme.bgCard,
                  side: BorderSide(
                    color: selected
                        ? AppTheme.goldChampagne
                        : AppTheme.borderSubtle,
                  ),
                  onSelected: (_) => setState(() => _selectedService = opt),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Your Name',
                hintText: 'e.g. Rahul Sharma',
                prefixIcon: Icon(Icons.person_outline, color: AppTheme.goldPrimary),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _businessController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Company / Business Name',
                hintText: 'e.g. Royal Jewels Jaipur',
                prefixIcon: Icon(Icons.business_outlined, color: AppTheme.goldPrimary),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notesController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Project Brief (Optional)',
                hintText: 'Tell us about your app or digital marketing goals...',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 18),
            GoldGradientButton(
              fullWidth: true,
              icon: Icons.chat_rounded,
              label: 'Send Inquiry on WhatsApp',
              onPressed: () {
                final msg = _composeMessage();
                Navigator.pop(context);
                ContactActions.openWhatsApp(context, message: msg);
              },
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: OutlineGoldButton(
                    icon: Icons.call_rounded,
                    label: 'Call Now',
                    onPressed: () {
                      Navigator.pop(context);
                      ContactActions.callOffice(context);
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlineGoldButton(
                    icon: Icons.email_outlined,
                    label: 'Send Email',
                    onPressed: () {
                      final msg = _composeMessage();
                      Navigator.pop(context);
                      ContactActions.sendEmail(
                        context,
                        subject: 'Project Inquiry: $_selectedService',
                        body: msg,
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                '${CompanyInfo.phoneDisplay}  •  ${CompanyInfo.locationShort}',
                style: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
