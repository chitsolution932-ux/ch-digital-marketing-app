import 'package:material_ui/material_ui.dart';
import '../data/company_data.dart';
import '../theme/app_theme.dart';
import '../utils/contact_actions.dart';
import '../widgets/luxury_widgets.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<int> onNavigateTab;

  const HomeScreen({super.key, required this.onNavigateTab});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTopBar(context),
                  const SizedBox(height: 20),
                  _buildHeroCard(context),
                  const SizedBox(height: 18),
                  _buildStatsGrid(),
                  const SizedBox(height: 24),
                  _buildAppDevSpotlight(context),
                  const SizedBox(height: 28),
                  SectionHeader(
                    eyebrow: 'Featured Case Studies',
                    title: 'Results That Speak Louder',
                    actionLabel: 'Services',
                    onAction: () => onNavigateTab(1),
                  ),
                  const SizedBox(height: 14),
                  _buildCaseStudiesCarousel(context),
                  const SizedBox(height: 28),
                  const SectionHeader(
                    eyebrow: 'Industries We Serve',
                    title: 'Built For Every Sector',
                  ),
                  const SizedBox(height: 14),
                  _buildIndustriesGrid(context),
                  const SizedBox(height: 28),
                  const SectionHeader(
                    eyebrow: 'Client Stories • 5.0 ★',
                    title: 'Trusted Across Jaipur & India',
                  ),
                  const SizedBox(height: 14),
                  _buildReviewsCarousel(),
                  const SizedBox(height: 28),
                  _buildAboutAndOfficeCard(context),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          'assets/images/logo.png',
          height: 44,
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) => const Text(
            'CH DIGITAL',
            style: TextStyle(
              color: AppTheme.goldChampagne,
              fontWeight: FontWeight.w900,
              fontSize: 18,
              letterSpacing: 1.2,
            ),
          ),
        ),
        const Spacer(),
        _CircleActionIcon(
          icon: Icons.call_rounded,
          tooltip: 'Call Office',
          onTap: () => ContactActions.callOffice(context),
        ),
        const SizedBox(width: 8),
        InkWell(
          onTap: () => showStrategyCallSheet(context),
          borderRadius: BorderRadius.circular(999),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(
              gradient: AppTheme.goldGradient,
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.bolt_rounded, size: 15, color: Color(0xFF0A0A10)),
                SizedBox(width: 4),
                Text(
                  'Book Call',
                  style: TextStyle(
                    color: Color(0xFF0A0A10),
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          colors: [Color(0xFF1D182C), Color(0xFF0D0F21), Color(0xFF080914)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: AppTheme.borderGold, width: 1.2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x28C9A45C),
            blurRadius: 32,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const GoldPillBadge(
            text: 'Jaipur • Android & iOS Apps + Digital Growth',
            icon: Icons.workspace_premium_rounded,
          ),
          const SizedBox(height: 16),
          ShaderMask(
            shaderCallback: (bounds) => AppTheme.goldGradient.createShader(
              Rect.fromLTWH(0, 0, bounds.width, bounds.height),
            ),
            child: const Text(
              "Meet Tomorrow's\nChallenges.",
              style: TextStyle(
                color: Colors.white,
                fontSize: 31,
                fontWeight: FontWeight.w900,
                height: 1.12,
                letterSpacing: -0.4,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'CH Digital Marketing combines Mobile App Engineering, Web Development, SEO, and Performance Marketing to turn ambitious brands into market leaders.',
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 13.8,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: GoldGradientButton(
                  icon: Icons.phone_iphone_rounded,
                  label: 'Live App Demos',
                  onPressed: () => onNavigateTab(2),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlineGoldButton(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: 'Strategy Call',
                  onPressed: () => showStrategyCallSheet(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Row(
            children: [
              Icon(Icons.verified_user_rounded,
                  size: 14, color: AppTheme.emerald),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Official Brand & Live App Capability Demo • Zero Payment Required',
                  style: TextStyle(
                    color: AppTheme.textMuted,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Row(
      children: CompanyData.stats.map((stat) {
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(
              right: stat == CompanyData.stats.last ? 0 : 8,
            ),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.borderSubtle),
            ),
            child: Column(
              children: [
                Text(
                  '${stat.value}${stat.suffix}',
                  style: const TextStyle(
                    color: AppTheme.goldChampagne,
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  stat.label,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildAppDevSpotlight(BuildContext context) {
    return LuxuryCard(
      highlightBorder: true,
      onTap: () => onNavigateTab(2),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              gradient: AppTheme.goldGradient,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.devices_rounded,
              color: Color(0xFF0A0A10),
              size: 28,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'WE BUILD ANDROID & iOS APPS',
                  style: TextStyle(
                    color: AppTheme.goldPrimary,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Interactive App Demo Hub',
                  style: TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 16.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Test 4 live interactive mini-apps & try our instant App Project Estimator.',
                  style: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: AppTheme.goldChampagne,
          ),
        ],
      ),
    );
  }

  Widget _buildCaseStudiesCarousel(BuildContext context) {
    return SizedBox(
      height: 222,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: CompanyData.caseStudies.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final cs = CompanyData.caseStudies[index];
          return SizedBox(
            width: 286,
            child: LuxuryCard(
              onTap: () => _showCaseStudyDetail(context, cs),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(cs.icon, size: 16, color: AppTheme.goldPrimary),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          cs.tag,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppTheme.goldPrimary,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.9,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    cs.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    cs.summary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 12.5,
                      height: 1.4,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      _MetricPill(
                        value: cs.metric1Value,
                        label: cs.metric1Label,
                      ),
                      const SizedBox(width: 8),
                      _MetricPill(
                        value: cs.metric2Value,
                        label: cs.metric2Label,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showCaseStudyDetail(BuildContext context, CaseStudyItem cs) {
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
            GoldPillBadge(text: cs.tag, icon: cs.icon),
            const SizedBox(height: 12),
            Text(
              cs.title,
              style: const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 21,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _MetricPill(
                    value: cs.metric1Value,
                    label: cs.metric1Label,
                    large: true,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _MetricPill(
                    value: cs.metric2Value,
                    label: cs.metric2Label,
                    large: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Text(
              'THE CHALLENGE',
              style: TextStyle(
                color: AppTheme.goldPrimary,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              cs.challenge,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 13.5,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'OUR EXECUTION',
              style: TextStyle(
                color: AppTheme.goldPrimary,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              cs.solution,
              style: const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 13.5,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 22),
            GoldGradientButton(
              fullWidth: true,
              icon: Icons.chat_rounded,
              label: 'Want Similar Results? Talk to Us',
              onPressed: () {
                Navigator.pop(ctx);
                ContactActions.openWhatsApp(
                  context,
                  message:
                      'Hi CH Digital! I saw your "${cs.title}" case study (${cs.metric1Value} ${cs.metric1Label}) in the app and would like to discuss similar growth for my business.',
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndustriesGrid(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: CompanyData.industries.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.28,
      ),
      itemBuilder: (context, i) {
        final item = CompanyData.industries[i];
        return LuxuryCard(
          padding: const EdgeInsets.all(14),
          onTap: () => ContactActions.openWhatsApp(
            context,
            message:
                'Hi CH Digital Marketing! I need an app / digital marketing strategy for my ${item.title} (${item.subtitle}) business.',
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.goldSubtle,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(item.icon, size: 18, color: AppTheme.goldChampagne),
              ),
              const SizedBox(height: 10),
              Text(
                item.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 3),
              Expanded(
                child: Text(
                  item.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 11.5,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildReviewsCarousel() {
    return SizedBox(
      height: 168,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: CompanyData.reviews.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final r = CompanyData.reviews[i];
          return SizedBox(
            width: 274,
            child: LuxuryCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.star_rounded,
                              size: 15, color: AppTheme.goldChampagne),
                          Icon(Icons.star_rounded,
                              size: 15, color: AppTheme.goldChampagne),
                          Icon(Icons.star_rounded,
                              size: 15, color: AppTheme.goldChampagne),
                          Icon(Icons.star_rounded,
                              size: 15, color: AppTheme.goldChampagne),
                          Icon(Icons.star_rounded,
                              size: 15, color: AppTheme.goldChampagne),
                        ],
                      ),
                      const Spacer(),
                      const Icon(Icons.verified_rounded,
                          size: 15, color: AppTheme.emerald),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: Text(
                      '"${r.quote}"',
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 12.5,
                        height: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 12,
                        backgroundColor: AppTheme.goldSubtle,
                        child: Text(
                          r.name[0],
                          style: const TextStyle(
                            color: AppTheme.goldChampagne,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          r.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        '• Client',
                        style: TextStyle(
                          color: AppTheme.textMuted,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAboutAndOfficeCard(BuildContext context) {
    return LuxuryCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(
                'assets/images/logo_icon.png',
                width: 44,
                height: 44,
                errorBuilder: (_, _, _) => const Icon(
                  Icons.auto_awesome,
                  color: AppTheme.goldPrimary,
                  size: 34,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      CompanyInfo.name,
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      CompanyInfo.tagline,
                      style: TextStyle(
                        color: AppTheme.goldPrimary,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            'Headquartered in Jaipur, we help brands across India grow through Android & iOS Mobile Apps, High-Converting Websites, SEO, 4K Video Production, and Data-Driven Performance Campaigns.',
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 13,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          _OfficeInfoRow(
            icon: Icons.location_on_outlined,
            text: CompanyInfo.address,
            onTap: () => ContactActions.openUrl(context, CompanyInfo.mapsQuery),
          ),
          const SizedBox(height: 8),
          _OfficeInfoRow(
            icon: Icons.phone_outlined,
            text: CompanyInfo.phoneDisplay,
            onTap: () => ContactActions.callOffice(context),
          ),
          const SizedBox(height: 8),
          _OfficeInfoRow(
            icon: Icons.public_rounded,
            text: 'chdigitalmarketing.com',
            onTap: () => ContactActions.openUrl(context, CompanyInfo.website),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: GoldGradientButton(
                  icon: Icons.chat_rounded,
                  label: 'WhatsApp Us',
                  onPressed: () => ContactActions.openWhatsApp(
                    context,
                    message:
                        'Hello CH Digital Marketing! I would like to connect regarding your app development & digital marketing services.',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              _CircleActionIcon(
                icon: Icons.camera_alt_outlined,
                tooltip: 'Instagram',
                onTap: () =>
                    ContactActions.openUrl(context, CompanyInfo.instagram),
              ),
              const SizedBox(width: 8),
              _CircleActionIcon(
                icon: Icons.facebook_rounded,
                tooltip: 'Facebook',
                onTap: () =>
                    ContactActions.openUrl(context, CompanyInfo.facebook),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CircleActionIcon extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const _CircleActionIcon({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppTheme.bgCard,
            shape: BoxShape.circle,
            border: Border.all(color: AppTheme.borderGold),
          ),
          child: Icon(icon, size: 18, color: AppTheme.goldChampagne),
        ),
      ),
    );
  }
}

class _MetricPill extends StatelessWidget {
  final String value;
  final String label;
  final bool large;

  const _MetricPill({
    required this.value,
    required this.label,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: large ? 0 : 1,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: large ? 12 : 8,
        ),
        decoration: BoxDecoration(
          color: const Color(0x18C9A45C),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.borderGold),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                color: AppTheme.goldChampagne,
                fontSize: large ? 20 : 15,
                fontWeight: FontWeight.w900,
              ),
            ),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OfficeInfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  const _OfficeInfoRow({
    required this.icon,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 17, color: AppTheme.goldPrimary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 12.8,
                  height: 1.4,
                ),
              ),
            ),
            const Icon(Icons.north_east_rounded,
                size: 14, color: AppTheme.goldPrimary),
          ],
        ),
      ),
    );
  }
}
