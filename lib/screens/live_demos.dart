import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../utils/contact_actions.dart';
import '../widgets/luxury_widgets.dart';

/// Shared chrome wrapping every interactive client mini-app demo.
class _DemoAppShell extends StatelessWidget {
  final String demoTitle;
  final String demoCategory;
  final Color accentColor;
  final Widget body;

  const _DemoAppShell({
    required this.demoTitle,
    required this.demoCategory,
    required this.accentColor,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgObsidian,
      appBar: AppBar(
        backgroundColor: AppTheme.bgSurface,
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 19),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              demoTitle,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppTheme.textPrimary,
              ),
            ),
            Text(
              'LIVE DEMO • $demoCategory • NO PAYMENT',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.0,
                color: accentColor,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: TextButton(
              onPressed: () => ContactActions.openWhatsApp(
                context,
                message:
                    'Hi CH Digital Marketing! I tried the "$demoTitle" ($demoCategory) interactive demo inside your app and want a similar Android & iOS app for my business.',
              ),
              style: TextButton.styleFrom(
                backgroundColor: AppTheme.goldSubtle,
                foregroundColor: AppTheme.goldChampagne,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999),
                  side: const BorderSide(color: AppTheme.borderGold),
                ),
              ),
              child: const Text(
                'Build Similar',
                style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
      body: body,
    );
  }
}

/// 1. LuxeStore — Interactive E-Commerce Showcase Demo (No Payment Gateway)
class EcommerceDemoScreen extends StatefulWidget {
  const EcommerceDemoScreen({super.key});

  @override
  State<EcommerceDemoScreen> createState() => _EcommerceDemoScreenState();
}

class _EcommerceDemoScreenState extends State<EcommerceDemoScreen> {
  String _cat = 'All';
  final Set<String> _wishlist = {'p1'};
  final List<String> _shortlist = [];

  static const _products = [
    (
      id: 'p1',
      name: 'Royal Kundan Heritage Watch',
      cat: 'Watches',
      price: '₹14,999',
      tag: 'BESTSELLER',
      icon: Icons.watch_rounded,
      color: Color(0xFFC9A45C),
    ),
    (
      id: 'p2',
      name: 'Jaipur Polki Gold Pendant',
      cat: 'Jewellery',
      price: '₹28,500',
      tag: 'LIMITED',
      icon: Icons.diamond_rounded,
      color: Color(0xFFE6D690),
    ),
    (
      id: 'p3',
      name: 'Obsidian Leather Weekender',
      cat: 'Fashion',
      price: '₹8,499',
      tag: 'NEW DROP',
      icon: Icons.work_outline_rounded,
      color: Color(0xFF56CCF2),
    ),
    (
      id: 'p4',
      name: 'Emerald Signet Cufflinks',
      cat: 'Jewellery',
      price: '₹6,200',
      tag: 'TRENDING',
      icon: Icons.auto_awesome_rounded,
      color: Color(0xFF2ECC71),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final items = _cat == 'All'
        ? _products
        : _products.where((p) => p.cat == _cat).toList();

    return _DemoAppShell(
      demoTitle: 'LuxeStore Jaipur',
      demoCategory: 'E-COMMERCE APP DEMO',
      accentColor: AppTheme.goldChampagne,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF231C2E), Color(0xFF101222)],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.borderGold),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CATALOG SHOWCASE UI',
                        style: TextStyle(
                          color: AppTheme.goldPrimary,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Wishlist & Inquiry Shopping Flow',
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Tap hearts, filter items & add to inquiry bag — zero checkout.',
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.goldSubtle,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${_shortlist.length}',
                        style: const TextStyle(
                          color: AppTheme.goldChampagne,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const Text(
                        'In Bag',
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            children: ['All', 'Watches', 'Jewellery', 'Fashion'].map((c) {
              final active = c == _cat;
              return ChoiceChip(
                label: Text(
                  c,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: active
                        ? const Color(0xFF0A0A10)
                        : AppTheme.textPrimary,
                  ),
                ),
                selected: active,
                selectedColor: AppTheme.goldPrimary,
                backgroundColor: AppTheme.bgCard,
                onSelected: (_) => setState(() => _cat = c),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.76,
            ),
            itemBuilder: (context, i) {
              final p = items[i];
              final isFav = _wishlist.contains(p.id);
              final added = _shortlist.contains(p.id);
              return LuxuryCard(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 3),
                          decoration: BoxDecoration(
                            color: p.color.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            p.tag,
                            style: TextStyle(
                              color: p.color,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            HapticFeedback.selectionClick();
                            setState(() {
                              if (isFav) {
                                _wishlist.remove(p.id);
                              } else {
                                _wishlist.add(p.id);
                              }
                            });
                          },
                          child: Icon(
                            isFav
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            size: 19,
                            color: isFav ? Colors.pinkAccent : AppTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0x10FFFFFF),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(p.icon, size: 42, color: p.color),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      p.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 12.8,
                        fontWeight: FontWeight.w700,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      p.price,
                      style: const TextStyle(
                        color: AppTheme.goldChampagne,
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          HapticFeedback.lightImpact();
                          setState(() {
                            if (added) {
                              _shortlist.remove(p.id);
                            } else {
                              _shortlist.add(p.id);
                            }
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          backgroundColor: added
                              ? AppTheme.goldPrimary
                              : Colors.transparent,
                          foregroundColor: added
                              ? const Color(0xFF0A0A10)
                              : AppTheme.goldChampagne,
                          side: const BorderSide(color: AppTheme.borderGold),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          added ? 'Shortlisted ✓' : 'Add to Inquiry',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          GoldGradientButton(
            fullWidth: true,
            icon: Icons.chat_rounded,
            label: _shortlist.isEmpty
                ? 'Want an E-Commerce App Like This?'
                : 'Send ${_shortlist.length} Item Inquiry (Demo Flow)',
            onPressed: () => ContactActions.openWhatsApp(
              context,
              message:
                  'Hi CH Digital Marketing! I tested the LuxeStore E-Commerce Demo App (${_shortlist.length} items shortlisted) and want a custom shopping app for my brand.',
            ),
          ),
        ],
      ),
    );
  }
}

/// 2. JaipurEstates — Interactive Real Estate + Live EMI Calculator Demo
class RealEstateDemoScreen extends StatefulWidget {
  const RealEstateDemoScreen({super.key});

  @override
  State<RealEstateDemoScreen> createState() => _RealEstateDemoScreenState();
}

class _RealEstateDemoScreenState extends State<RealEstateDemoScreen> {
  String _bhk = 'All';
  double _loanLakhs = 65;
  double _tenureYears = 15;
  final Set<String> _bookedVisits = {};

  static const _properties = [
    (
      id: 're1',
      title: 'Skyline Residency • 3 BHK',
      area: 'Vaishali Nagar, Jaipur',
      bhk: '3 BHK',
      price: '₹82 Lakhs',
      sqft: '1,680 sq.ft',
    ),
    (
      id: 're2',
      title: 'Golden Crest Villa • 4 BHK',
      area: 'Malviya Nagar, Jaipur',
      bhk: 'Villa',
      price: '₹1.85 Cr',
      sqft: '2,950 sq.ft',
    ),
    (
      id: 're3',
      title: 'Urban Aura Homes • 2 BHK',
      area: 'Jagatpura, Jaipur',
      bhk: '2 BHK',
      price: '₹48 Lakhs',
      sqft: '1,180 sq.ft',
    ),
  ];

  int _computeMonthlyEmi() {
    final principal = _loanLakhs * 100000;
    const annualRate = 8.6;
    final r = annualRate / 12 / 100;
    final n = _tenureYears * 12;
    final factor = math.pow(1 + r, n);
    return ((principal * r * factor) / (factor - 1)).round();
  }

  @override
  Widget build(BuildContext context) {
    final list = _bhk == 'All'
        ? _properties
        : _properties.where((p) => p.bhk == _bhk).toList();
    final emi = _computeMonthlyEmi();

    return _DemoAppShell(
      demoTitle: 'JaipurEstates Pro',
      demoCategory: 'REAL ESTATE APP DEMO',
      accentColor: AppTheme.skyAccent,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 32),
        children: [
          LuxuryCard(
            highlightBorder: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const GoldPillBadge(
                  text: 'Interactive EMI Calculator Widget',
                  icon: Icons.calculate_rounded,
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Estimated Monthly EMI',
                      style: TextStyle(
                          color: AppTheme.textSecondary, fontSize: 13),
                    ),
                    Text(
                      '₹${emi.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]},')}/mo',
                      style: const TextStyle(
                        color: AppTheme.goldChampagne,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Loan Amount',
                        style: TextStyle(color: AppTheme.textMuted, fontSize: 12)),
                    Text('₹${_loanLakhs.round()} Lakhs',
                        style: const TextStyle(
                            color: AppTheme.textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 12.5)),
                  ],
                ),
                Slider(
                  value: _loanLakhs,
                  min: 20,
                  max: 200,
                  divisions: 36,
                  activeColor: AppTheme.goldPrimary,
                  onChanged: (v) => setState(() => _loanLakhs = v),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Tenure (at 8.6% p.a.)',
                        style: TextStyle(color: AppTheme.textMuted, fontSize: 12)),
                    Text('${_tenureYears.round()} Years',
                        style: const TextStyle(
                            color: AppTheme.textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 12.5)),
                  ],
                ),
                Slider(
                  value: _tenureYears,
                  min: 5,
                  max: 30,
                  divisions: 25,
                  activeColor: AppTheme.goldPrimary,
                  onChanged: (v) => setState(() => _tenureYears = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            children: ['All', '2 BHK', '3 BHK', 'Villa'].map((b) {
              final active = b == _bhk;
              return ChoiceChip(
                label: Text(
                  b,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: active
                        ? const Color(0xFF0A0A10)
                        : AppTheme.textPrimary,
                  ),
                ),
                selected: active,
                selectedColor: AppTheme.goldPrimary,
                backgroundColor: AppTheme.bgCard,
                onSelected: (_) => setState(() => _bhk = b),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          ...list.map((prop) {
            final booked = _bookedVisits.contains(prop.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: LuxuryCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppTheme.skyAccent.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.apartment_rounded,
                              color: AppTheme.skyAccent),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                prop.title,
                                style: const TextStyle(
                                  color: AppTheme.textPrimary,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${prop.area} • ${prop.sqft}',
                                style: const TextStyle(
                                  color: AppTheme.textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text(
                          prop.price,
                          style: const TextStyle(
                            color: AppTheme.goldChampagne,
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const Spacer(),
                        OutlinedButton.icon(
                          onPressed: () {
                            HapticFeedback.lightImpact();
                            setState(() => _bookedVisits.add(prop.id));
                          },
                          icon: Icon(
                            booked
                                ? Icons.check_circle_rounded
                                : Icons.calendar_month_rounded,
                            size: 16,
                          ),
                          label: Text(
                            booked ? 'Visit Requested' : 'Book Site Visit',
                            style: const TextStyle(
                                fontSize: 12, fontWeight: FontWeight.w700),
                          ),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: booked
                                ? AppTheme.emerald
                                : AppTheme.goldChampagne,
                            side: BorderSide(
                              color: booked
                                  ? AppTheme.emerald
                                  : AppTheme.borderGold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

/// 3. CarePlus — Interactive Healthcare / Doctor Appointment Demo
class HealthcareDemoScreen extends StatefulWidget {
  const HealthcareDemoScreen({super.key});

  @override
  State<HealthcareDemoScreen> createState() => _HealthcareDemoScreenState();
}

class _HealthcareDemoScreenState extends State<HealthcareDemoScreen> {
  int _selectedDoctor = 0;
  String _selectedSlot = '11:30 AM';
  bool _confirmed = false;

  static const _doctors = [
    (
      name: 'Dr. Ananya Sharma',
      spec: 'Cardiologist • 14 Yrs Exp',
      rating: '4.9',
    ),
    (
      name: 'Dr. Vikram Rathore',
      spec: 'Dental Implant Specialist • 11 Yrs Exp',
      rating: '4.8',
    ),
    (
      name: 'Dr. Meera Khandelwal',
      spec: 'Dermatologist • 9 Yrs Exp',
      rating: '5.0',
    ),
  ];

  static const _slots = [
    '10:00 AM',
    '11:30 AM',
    '02:15 PM',
    '04:30 PM',
    '06:00 PM',
  ];

  @override
  Widget build(BuildContext context) {
    final doc = _doctors[_selectedDoctor];
    return _DemoAppShell(
      demoTitle: 'CarePlus Clinics',
      demoCategory: 'APPOINTMENT APP DEMO',
      accentColor: AppTheme.emerald,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 32),
        children: [
          const Text(
            'Select Specialist',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          ...List.generate(_doctors.length, (i) {
            final d = _doctors[i];
            final active = i == _selectedDoctor;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: LuxuryCard(
                highlightBorder: active,
                padding: const EdgeInsets.all(14),
                onTap: () => setState(() {
                  _selectedDoctor = i;
                  _confirmed = false;
                }),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: AppTheme.emerald.withValues(alpha: 0.16),
                      child: const Icon(Icons.medical_services_rounded,
                          color: AppTheme.emerald),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            d.name,
                            style: const TextStyle(
                              color: AppTheme.textPrimary,
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            d.spec,
                            style: const TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded,
                            size: 15, color: AppTheme.goldChampagne),
                        const SizedBox(width: 2),
                        Text(
                          d.rating,
                          style: const TextStyle(
                            color: AppTheme.goldChampagne,
                            fontWeight: FontWeight.w800,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 10),
          const Text(
            'Choose Today\'s Time Slot',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _slots.map((slot) {
              final active = slot == _selectedSlot;
              return ChoiceChip(
                label: Text(
                  slot,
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
                onSelected: (_) => setState(() {
                  _selectedSlot = slot;
                  _confirmed = false;
                }),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          if (_confirmed)
            LuxuryCard(
              highlightBorder: true,
              child: Row(
                children: [
                  const Icon(Icons.check_circle_rounded,
                      color: AppTheme.emerald, size: 30),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Demo Booking Confirmed!',
                          style: TextStyle(
                            color: AppTheme.emerald,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${doc.name} • Today at $_selectedSlot (Zero Payment Demo)',
                          style: const TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
          else
            GoldGradientButton(
              fullWidth: true,
              icon: Icons.event_available_rounded,
              label: 'Confirm Demo Appointment ($_selectedSlot)',
              onPressed: () => setState(() => _confirmed = true),
            ),
        ],
      ),
    );
  }
}

/// 4. FoodCraft — Interactive Hospitality & Table Reservation Demo
class HospitalityDemoScreen extends StatefulWidget {
  const HospitalityDemoScreen({super.key});

  @override
  State<HospitalityDemoScreen> createState() => _HospitalityDemoScreenState();
}

class _HospitalityDemoScreenState extends State<HospitalityDemoScreen> {
  int _guests = 4;
  String _seating = 'Rooftop Lounge';
  bool _reserved = false;

  static const _menu = [
    ('Truffle Dal Makhani', 'Signature • Slow cooked 24 hrs', '₹495'),
    ('Saffron Paneer Tikka', 'Charcoal Tandoor • Chef Special', '₹425'),
    ('Rose Gold Mocktail', 'Artisanal Beverage • Jaipur Edition', '₹260'),
  ];

  @override
  Widget build(BuildContext context) {
    return _DemoAppShell(
      demoTitle: 'FoodCraft Dining',
      demoCategory: 'HOSPITALITY APP DEMO',
      accentColor: Colors.orangeAccent,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 32),
        children: [
          LuxuryCard(
            highlightBorder: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'LIVE TABLE RESERVATION',
                  style: TextStyle(
                    color: AppTheme.goldPrimary,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Text(
                      'Guests',
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: _guests > 1
                          ? () => setState(() {
                                _guests--;
                                _reserved = false;
                              })
                          : null,
                      icon: const Icon(Icons.remove_circle_outline,
                          color: AppTheme.goldPrimary),
                    ),
                    Text(
                      '$_guests',
                      style: const TextStyle(
                        color: AppTheme.goldChampagne,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    IconButton(
                      onPressed: _guests < 12
                          ? () => setState(() {
                                _guests++;
                                _reserved = false;
                              })
                          : null,
                      icon: const Icon(Icons.add_circle_outline,
                          color: AppTheme.goldPrimary),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: ['Rooftop Lounge', 'Indoor Fine Dine', 'Private Pod']
                      .map((zone) {
                    final active = zone == _seating;
                    return ChoiceChip(
                      label: Text(
                        zone,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: active
                              ? const Color(0xFF0A0A10)
                              : AppTheme.textPrimary,
                        ),
                      ),
                      selected: active,
                      selectedColor: AppTheme.goldPrimary,
                      backgroundColor: AppTheme.bgCard,
                      onSelected: (_) => setState(() {
                        _seating = zone;
                        _reserved = false;
                      }),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                if (_reserved)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.emerald.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTheme.emerald),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle_rounded,
                            color: AppTheme.emerald),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Table for $_guests reserved in $_seating (Demo Mode).',
                            style: const TextStyle(
                              color: AppTheme.textPrimary,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  GoldGradientButton(
                    fullWidth: true,
                    icon: Icons.restaurant_menu_rounded,
                    label: 'Reserve Demo Table ($_guests Guests)',
                    onPressed: () => setState(() => _reserved = true),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Interactive Digital Menu Preview',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          ..._menu.map(
            (m) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: LuxuryCard(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.orangeAccent.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.local_dining_rounded,
                          color: Colors.orangeAccent),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            m.$1,
                            style: const TextStyle(
                              color: AppTheme.textPrimary,
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            m.$2,
                            style: const TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      m.$3,
                      style: const TextStyle(
                        color: AppTheme.goldChampagne,
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
