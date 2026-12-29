import 'package:material_ui/material_ui.dart';
import '../data/company_data.dart';
import '../theme/app_theme.dart';
import '../utils/contact_actions.dart';
import '../widgets/luxury_widgets.dart';

class ServicesScreen extends StatefulWidget {
  final VoidCallback onOpenDemoHub;

  const ServicesScreen({super.key, required this.onOpenDemoHub});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  String _selectedCategory = 'All';
  int? _expandedFaq;

  static const List<String> _categories = [
    'All',
    'App & Web',
    'Marketing',
    'Brand & SEO',
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedCategory == 'All'
        ? CompanyData.services
        : CompanyData.services
            .where((s) => s.category == _selectedCategory)
            .toList();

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
                    text: 'What We Do • End-to-End Agency',
                    icon: Icons.layers_rounded,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Services Built For\nReal Business Growth',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      height: 1.18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Tap any capability to inspect deliverables, tech stack, and connect directly with our Jaipur strategists.',
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 13.5,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 18),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _categories.map((cat) {
                        final active = cat == _selectedCategory;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(
                              cat,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: active
                                    ? const Color(0xFF0A0A10)
                                    : AppTheme.textPrimary,
                              ),
                            ),
                            selected: active,
                            selectedColor: AppTheme.goldPrimary,
                            backgroundColor: AppTheme.bgCard,
                            side: BorderSide(
                              color: active
                                  ? AppTheme.goldChampagne
                                  : AppTheme.borderSubtle,
                            ),
                            onSelected: (_) =>
                                setState(() => _selectedCategory = cat),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...filtered.map(
                    (service) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _ServiceCard(
                        service: service,
                        onTap: () => _showServiceDetail(context, service),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const SectionHeader(
                    eyebrow: 'Frequently Asked',
                    title: 'Everything You Need To Know',
                  ),
                  const SizedBox(height: 12),
                  ...List.generate(CompanyData.faqs.length, (i) {
                    final faq = CompanyData.faqs[i];
                    final isOpen = _expandedFaq == i;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: LuxuryCard(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        onTap: () => setState(
                          () => _expandedFaq = isOpen ? null : i,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    faq.question,
                                    style: const TextStyle(
                                      color: AppTheme.textPrimary,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Icon(
                                  isOpen
                                      ? Icons.keyboard_arrow_up_rounded
                                      : Icons.keyboard_arrow_down_rounded,
                                  color: AppTheme.goldPrimary,
                                ),
                              ],
                            ),
                            if (isOpen) ...[
                              const SizedBox(height: 10),
                              Text(
                                faq.answer,
                                style: const TextStyle(
                                  color: AppTheme.textSecondary,
                                  fontSize: 13,
                                  height: 1.48,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showServiceDetail(BuildContext context, ServiceItem service) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: const BoxDecoration(
          color: AppTheme.bgSurface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          border: Border(top: BorderSide(color: AppTheme.goldPrimary, width: 1.2)),
        ),
        padding: const EdgeInsets.fromLTRB(22, 14, 22, 30),
        child: SingleChildScrollView(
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
              const SizedBox(height: 16),
              GoldPillBadge(text: service.tag, icon: service.icon),
              const SizedBox(height: 12),
              Text(
                service.title,
                style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                service.fullDesc,
                style: const TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 13.5,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'KEY DELIVERABLES',
                style: TextStyle(
                  color: AppTheme.goldPrimary,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.3,
                ),
              ),
              const SizedBox(height: 10),
              ...service.deliverables.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 2),
                        child: Icon(
                          Icons.check_circle_rounded,
                          size: 16,
                          color: AppTheme.goldChampagne,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          item,
                          style: const TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 13.2,
                            height: 1.35,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: service.techStack
                    .map(
                      (t) => Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppTheme.bgCard,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppTheme.borderSubtle),
                        ),
                        child: Text(
                          t,
                          style: const TextStyle(
                            color: AppTheme.goldChampagne,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 22),
              if (service.id == 'app-dev') ...[
                OutlineGoldButton(
                  fullWidth: true,
                  icon: Icons.play_circle_outline_rounded,
                  label: 'Try Live App Demos First',
                  onPressed: () {
                    Navigator.pop(ctx);
                    widget.onOpenDemoHub();
                  },
                ),
                const SizedBox(height: 10),
              ],
              GoldGradientButton(
                fullWidth: true,
                icon: Icons.chat_rounded,
                label: 'Discuss ${service.title} on WhatsApp',
                onPressed: () {
                  Navigator.pop(ctx);
                  ContactActions.openWhatsApp(
                    context,
                    message:
                        'Hello CH Digital Marketing! I am interested in your ${service.title} service and would like a free consultation.',
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final ServiceItem service;
  final VoidCallback onTap;

  const _ServiceCard({required this.service, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return LuxuryCard(
      highlightBorder: service.featured,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: service.featured ? AppTheme.goldGradient : null,
                  color: service.featured ? null : AppTheme.goldSubtle,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  service.icon,
                  size: 22,
                  color: service.featured
                      ? const Color(0xFF0A0A10)
                      : AppTheme.goldChampagne,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          '${service.number} • ${service.tag}',
                          style: const TextStyle(
                            color: AppTheme.goldPrimary,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.1,
                          ),
                        ),
                        if (service.featured) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppTheme.emerald.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: const Text(
                              'SIGNATURE',
                              style: TextStyle(
                                color: AppTheme.emerald,
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      service.title,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.north_east_rounded,
                size: 18,
                color: AppTheme.goldPrimary,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            service.shortDesc,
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
            children: service.techStack
                .take(4)
                .map(
                  (tag) => Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0x10FFFFFF),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      tag,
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
    );
  }
}
