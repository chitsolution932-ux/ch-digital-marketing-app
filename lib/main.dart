import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'data/company_data.dart';
import 'screens/demo_hub_screen.dart';
import 'screens/home_screen.dart';
import 'screens/plans_screen.dart';
import 'screens/services_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarColor: AppTheme.bgObsidian,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const ChDigitalApp());
}

class ChDigitalApp extends StatelessWidget {
  const ChDigitalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: CompanyInfo.name,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.buildTheme(),
      home: const _SplashEntryGate(),
    );
  }
}

class _SplashEntryGate extends StatefulWidget {
  const _SplashEntryGate();

  @override
  State<_SplashEntryGate> createState() => _SplashEntryGateState();
}

class _SplashEntryGateState extends State<_SplashEntryGate>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  late final Animation<double> _fade;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _scale = CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
    Future<void>.delayed(const Duration(milliseconds: 1450), () {
      if (mounted) setState(() => _ready = true);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_ready) return const MainShell();

    return Scaffold(
      backgroundColor: AppTheme.bgObsidian,
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 0.9,
            colors: [Color(0xFF1D172B), AppTheme.bgObsidian],
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: _fade,
            child: ScaleTransition(
              scale: _scale,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.borderGold, width: 1.5),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x35C9A45C),
                          blurRadius: 36,
                          spreadRadius: 4,
                        ),
                      ],
                    ),
                    child: Image.asset(
                      'assets/images/logo_icon.png',
                      width: 96,
                      height: 96,
                      errorBuilder: (_, _, _) => const Icon(
                        Icons.auto_awesome,
                        color: AppTheme.goldChampagne,
                        size: 64,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'CH DIGITAL MARKETING',
                    style: TextStyle(
                      color: AppTheme.goldChampagne,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    CompanyInfo.tagline,
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2.0,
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

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _goTo(int tab) {
    if (tab == _index) return;
    HapticFeedback.selectionClick();
    setState(() => _index = tab);
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(onNavigateTab: _goTo),
      ServicesScreen(onOpenDemoHub: () => _goTo(2)),
      const DemoHubScreen(),
      const PlansScreen(),
    ];

    return Scaffold(
      backgroundColor: AppTheme.bgObsidian,
      extendBody: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: AppTheme.heroGlowGradient,
              ),
              child: IndexedStack(index: _index, children: screens),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: SafeArea(
              top: false,
              child: _FloatingNavBar(
                currentIndex: _index,
                onSelect: _goTo,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onSelect;

  const _FloatingNavBar({
    required this.currentIndex,
    required this.onSelect,
  });

  static const _items = [
    (icon: Icons.home_rounded, label: 'Home'),
    (icon: Icons.grid_view_rounded, label: 'Services'),
    (icon: Icons.phone_iphone_rounded, label: 'App Demos'),
    (icon: Icons.workspace_premium_rounded, label: 'Plans'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xF00D0E1D),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.borderGold, width: 1.1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x88000000),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: List.generate(_items.length, (i) {
          final item = _items[i];
          final active = i == currentIndex;
          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onSelect(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  gradient: active ? AppTheme.goldGradient : null,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      item.icon,
                      size: 20,
                      color: active
                          ? const Color(0xFF0A0A10)
                          : AppTheme.textSecondary,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: active
                            ? const Color(0xFF0A0A10)
                            : AppTheme.textSecondary,
                        fontSize: 10.5,
                        fontWeight: active ? FontWeight.w900 : FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
