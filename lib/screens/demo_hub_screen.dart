import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../utils/contact_actions.dart';
import '../widgets/luxury_widgets.dart';
import 'live_demos.dart';

/// App Development Demo Hub:
/// Showcases CH Digital Marketing's Android & iOS engineering through
/// 4 live clickable mini-apps + an interactive App Project Scope Estimator.
class DemoHubScreen extends StatefulWidget {
  const DemoHubScreen({super.key});

  @override
  State<DemoHubScreen> createState() => _DemoHubScreenState();
}

class _DemoHubScreenState extends State<DemoHubScreen> {
  int _tab = 0; // 0 = Live Mini-Apps, 1 = App Scope Estimator

  // Estimator State (strictly zero payment gateway)
  String _platform = 'Android + iOS';
  String _appType = 'Business Showcase';
  final Set<String> _features = {
    'WhatsApp & Call Sync',
    'Push Notifications',
    'Dark & Brand Theme',
  };

  static const _platforms = [
    'Android Only',
    'iOS Only',
    'Android + iOS',
    'Apps + Admin Web',
  ];

  static const _appTypes = [
    'Business Showcase',
    'E-Commerce Catalog',
    'Booking / Clinic',
    'Real Estate Portal',
    'Custom Startup MVP',
  ];

  static const _allFeatures = [
    'WhatsApp & Call Sync',
    'Push Notifications',
    'Dark & Brand Theme',
    'Live Google Maps',
    'Hindi + English UI',
    'Analytics Dashboard',
  ];

  (int minWeeks, int maxWeeks, String stack) _estimate() {
    int base = switch (_appType) {
      'Business Showcase' => 2,
      'Booking / Clinic' => 4,
      'Real Estate Portal' => 4,
      'E-Commerce Catalog' => 5,
      _ => 6,
    };
    if (_platform == 'Apps + Admin Web') base += 2;
    if (_features.length >= 5) base += 1;

    final stack = _platform == 'Apps + Admin Web'
        ? 'Flutter (Android & iOS) + Cloud Admin Dashboard'
        : 'Flutter Single Codebase • $_platform • Cloud Ready';

    return (base, base + 2, stack);
  }

  @override
  Widget build(BuildContext context) {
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
                    text: 'App Development Studio • Android & iOS',
                    icon: Icons.phone_iphone_rounded,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Experience Our App\nEngineering Live',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      height: 1.18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Built to demonstrate CH Digital Marketing\'s mobile app capabilities. Tap any live demo app or configure your custom app scope below.',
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
                        _HubTabButton(
                          label: 'Live Mini-Apps (4)',
                          selected: _tab == 0,
                          onTap: () => setState(() => _tab = 0),
                        ),
                        _HubTabButton(
                          label: 'App Estimator',
                          selected: _tab == 1,
                          onTap: () => setState(() => _tab = 1),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  if (_tab == 0)
                    _buildLiveDemosList(context)
                  else
                    _buildEstimator(context),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLiveDemosList(BuildContext context) {
    final demos = [
      (
        title: 'LuxeStore Jaipur',
        subtitle: 'E-Commerce & Luxury Catalog App',
        desc:
            'Interactive category filters, wishlist hearts, product cards & WhatsApp inquiry bag — zero payment gateway.',
        icon: Icons.shopping_bag_rounded,
        accent: AppTheme.goldChampagne,
        tags: ['Catalog UI', 'Wishlist', 'Inquiry Bag'],
        page: const EcommerceDemoScreen(),
      ),
      (
        title: 'JaipurEstates Pro',
        subtitle: 'Real Estate Listings + Live EMI Slider',
        desc:
            'Explore Jaipur properties by BHK, calculate live monthly EMIs with smooth sliders & request site visits.',
        icon: Icons.apartment_rounded,
        accent: AppTheme.skyAccent,
        tags: ['BHK Filter', 'EMI Calculator', 'Site Visit'],
        page: const RealEstateDemoScreen(),
      ),
      (
        title: 'CarePlus Clinics',
        subtitle: 'Healthcare & Doctor Appointment App',
        desc:
            'Pick specialists, select real-time appointment slots & experience instant confirmation UI.',
        icon: Icons.local_hospital_rounded,
        accent: AppTheme.emerald,
        tags: ['Doctors', 'Time Slots', 'Instant Confirm'],
        page: const HealthcareDemoScreen(),
      ),
      (
        title: 'FoodCraft Dining',
        subtitle: 'Cafe Menu & Live Table Booking App',
        desc:
            'Interactive guest stepper, seating zone picker, table reservation & digital signature menu showcase.',
        icon: Icons.restaurant_rounded,
        accent: Colors.orangeAccent,
        tags: ['Table Booking', 'Guest Stepper', 'Menu UI'],
        page: const HospitalityDemoScreen(),
      ),
    ];

    return Column(
      children: [
        ...demos.map(
          (d) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: LuxuryCard(
              highlightBorder: d.title == 'LuxeStore Jaipur',
              onTap: () {
                HapticFeedback.lightImpact();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => d.page),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: d.accent.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: d.accent.withValues(alpha: 0.45),
                          ),
                        ),
                        child: Icon(d.icon, color: d.accent, size: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              d.title,
                              style: const TextStyle(
                                color: AppTheme.textPrimary,
                                fontSize: 16.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              d.subtitle,
                              style: TextStyle(
                                color: d.accent,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          gradient: AppTheme.goldGradient,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.play_arrow_rounded,
                                size: 15, color: Color(0xFF0A0A10)),
                            SizedBox(width: 2),
                            Text(
                              'TRY',
                              style: TextStyle(
                                color: Color(0xFF0A0A10),
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    d.desc,
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 13,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: d.tags
                        .map(
                          (t) => Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 9, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0x10FFFFFF),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              t,
                              style: const TextStyle(
                                color: AppTheme.textSecondary,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        LuxuryCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'This Entire App Is Also Our Live Portfolio!',
                style: TextStyle(
                  color: AppTheme.goldChampagne,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Compiled natively for both Android & iOS from a single Flutter codebase — smooth 60fps animations, custom branding, and zero payment friction.',
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 12.8,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEstimator(BuildContext context) {
    final (minW, maxW, stack) = _estimate();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '1. TARGET PLATFORMS',
          style: TextStyle(
            color: AppTheme.goldPrimary,
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.3,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _platforms.map((p) {
            final selected = p == _platform;
            return ChoiceChip(
              label: Text(
                p,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: selected
                      ? const Color(0xFF0A0A10)
                      : AppTheme.textPrimary,
                ),
              ),
              selected: selected,
              selectedColor: AppTheme.goldPrimary,
              backgroundColor: AppTheme.bgCard,
              onSelected: (_) => setState(() => _platform = p),
            );
          }).toList(),
        ),
        const SizedBox(height: 18),
        const Text(
          '2. APPLICATION CATEGORY',
          style: TextStyle(
            color: AppTheme.goldPrimary,
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.3,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _appTypes.map((t) {
            final selected = t == _appType;
            return ChoiceChip(
              label: Text(
                t,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: selected
                      ? const Color(0xFF0A0A10)
                      : AppTheme.textPrimary,
                ),
              ),
              selected: selected,
              selectedColor: AppTheme.goldPrimary,
              backgroundColor: AppTheme.bgCard,
              onSelected: (_) => setState(() => _appType = t),
            );
          }).toList(),
        ),
        const SizedBox(height: 18),
        const Text(
          '3. KEY MODULES (NO PAYMENT GATEWAY)',
          style: TextStyle(
            color: AppTheme.goldPrimary,
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.3,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _allFeatures.map((f) {
            final selected = _features.contains(f);
            return FilterChip(
              label: Text(
                f,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: selected
                      ? const Color(0xFF0A0A10)
                      : AppTheme.textPrimary,
                ),
              ),
              selected: selected,
              selectedColor: AppTheme.goldChampagne,
              checkmarkColor: const Color(0xFF0A0A10),
              backgroundColor: AppTheme.bgCard,
              onSelected: (v) {
                HapticFeedback.selectionClick();
                setState(() {
                  if (v) {
                    _features.add(f);
                  } else {
                    _features.remove(f);
                  }
                });
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 22),
        LuxuryCard(
          highlightBorder: true,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const GoldPillBadge(
                text: 'Instant Blueprint Estimate',
                icon: Icons.auto_awesome_rounded,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'ESTIMATED TIMELINE',
                          style: TextStyle(
                            color: AppTheme.textMuted,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.1,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$minW – $maxW Weeks',
                          style: const TextStyle(
                            color: AppTheme.goldChampagne,
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppTheme.emerald.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: AppTheme.emerald.withValues(alpha: 0.5)),
                    ),
                    child: Text(
                      '${_features.length} Modules',
                      style: const TextStyle(
                        color: AppTheme.emerald,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Recommended Stack: $stack',
                style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Includes UI/UX Figma design, Android & iOS builds, QA testing, and Play Store / App Store submission guidance.',
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 12.5,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 18),
              GoldGradientButton(
                fullWidth: true,
                icon: Icons.chat_rounded,
                label: 'Share Scope on WhatsApp for Free Quote',
                onPressed: () {
                  final modules = _features.isEmpty
                      ? 'Core Essentials'
                      : _features.join(', ');
                  ContactActions.openWhatsApp(
                    context,
                    message:
                        'Hello CH Digital Marketing! I configured an app scope in your App Estimator:\n\n'
                        '• Platform: $_platform\n'
                        '• App Type: $_appType\n'
                        '• Modules: $modules\n'
                        '• Estimated Timeline: $minW–$maxW Weeks\n\n'
                        'Please share a free custom proposal & demo call.',
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HubTabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _HubTabButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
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
