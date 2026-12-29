import 'package:material_ui/material_ui.dart';
import '../data/company_data.dart';
import '../theme/app_theme.dart';
import '../utils/contact_actions.dart';
import '../widgets/luxury_widgets.dart';

/// Inquiry-only Plans & Packages screen — strictly ZERO payment gateways.
class PlansScreen extends StatefulWidget {
  const PlansScreen({super.key});

  @override
  State<PlansScreen> createState() => _PlansScreenState();
}

class _PlansScreenState extends State<PlansScreen> {
  int _selectedTrack = 0; // 0 = Digital Marketing, 1 = Mobile App Packages

  @override
  Widget build(BuildContext context) {
    final plans = _selectedTrack == 0
        ? CompanyData.marketingPlans
        : CompanyData.appPackages;

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const GoldPillBadge(
                    text: 'Inquiry Only • No Payment Gateway',
                    icon: Icons.verified_user_rounded,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Transparent Plans &\nCustom App Packages',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      height: 1.18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Explore our monthly digital growth packages and Android + iOS app tiers. Zero in-app checkout — tap any plan for a free WhatsApp consultation.',
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 13.5,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppTheme.bgCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.borderGold),
                    ),
                    child: Row(
                      children: [
                        _SegmentBtn(
                          label: 'Digital Marketing',
                          selected: _selectedTrack == 0,
                          onTap: () => setState(() => _selectedTrack = 0),
                        ),
                        _SegmentBtn(
                          label: 'Android & iOS Apps',
                          selected: _selectedTrack == 1,
                          onTap: () => setState(() => _selectedTrack = 1),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  ...plans.map(
                    (plan) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _PlanCard(plan: plan),
                    ),
                  ),
                  LuxuryCard(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Need a Custom Combo?',
                          style: TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 16.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Combine Mobile App Development + Website + SEO & Social Media into a single growth roadmap tailored to your business.',
                          style: TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 13,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 14),
                        OutlineGoldButton(
                          fullWidth: true,
                          icon: Icons.calendar_today_rounded,
                          label: 'Schedule Free Strategy Call',
                          onPressed: () => showStrategyCallSheet(
                            context,
                            initialInterest: 'Complete Brand + App Package',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SegmentBtn extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SegmentBtn({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            gradient: selected ? AppTheme.goldGradient : null,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected
                  ? const Color(0xFF0A0A10)
                  : AppTheme.textSecondary,
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final PlanItem plan;

  const _PlanCard({required this.plan});

  @override
  Widget build(BuildContext context) {
    return LuxuryCard(
      highlightBorder: plan.isPopular,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  gradient: plan.isPopular ? AppTheme.goldGradient : null,
                  color: plan.isPopular ? null : AppTheme.goldSubtle,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  plan.badge,
                  style: TextStyle(
                    color: plan.isPopular
                        ? const Color(0xFF0A0A10)
                        : AppTheme.goldChampagne,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                plan.periodLabel,
                style: const TextStyle(
                  color: AppTheme.textMuted,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            plan.name,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                plan.priceLabel,
                style: const TextStyle(
                  color: AppTheme.goldChampagne,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              if (plan.priceLabel.startsWith('₹')) ...[
                const SizedBox(width: 4),
                Text(
                  plan.periodLabel,
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 6),
          Text(
            plan.subtitle,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 13,
              height: 1.4,
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(height: 1, color: AppTheme.borderSubtle),
          ),
          ...plan.features.map(
            (feat) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.check_circle_rounded,
                      size: 16,
                      color: AppTheme.goldPrimary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      feat,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 13,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          if (plan.isPopular)
            GoldGradientButton(
              fullWidth: true,
              icon: Icons.chat_rounded,
              label: plan.ctaText,
              onPressed: () => _inquire(context),
            )
          else
            OutlineGoldButton(
              fullWidth: true,
              icon: Icons.chat_rounded,
              label: plan.ctaText,
              onPressed: () => _inquire(context),
            ),
        ],
      ),
    );
  }

  void _inquire(BuildContext context) {
    ContactActions.openWhatsApp(
      context,
      message:
          'Hello CH Digital Marketing! I am interested in the "${plan.name}" (${plan.priceLabel} ${plan.periodLabel}) shown in your official app. Please share more details.',
    );
  }
}
