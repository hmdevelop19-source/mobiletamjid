import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../state/app_state.dart';
import '../widgets/app_top_bar.dart';
import '../widgets/ornaments/islamic_ornament.dart';
import 'beranda/beranda_tab.dart';
import 'santri/santri_tab.dart';
import 'keuangan/keuangan_tab.dart';
import 'profil/profil_tab.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final appState = AppState();

  final List<Widget> _tabs = const [
    BerandaTab(),
    SantriTab(),
    KeuanganTab(),
    ProfilTab(),
  ];

  final List<String> _titles = const [
    'TAMJID WALI',
    'Santri',
    'BMS',
    'Profil Wali',
  ];

  @override
  void initState() {
    super.initState();
    appState.addListener(_onStateChange);
  }

  @override
  void dispose() {
    appState.removeListener(_onStateChange);
    super.dispose();
  }

  void _onStateChange() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final currentIdx = appState.currentNavIndex;

    return Scaffold(
      appBar: AppTopBar(
        title: _titles[currentIdx],
        showBackButton: false,
      ),
      body: Stack(
        children: [
          // 0. Islamic Background Ambient Layer (Exact User Islamic Girih Pattern)
          const Positioned.fill(
            child: IslamicWatermarkBackground(
              color: AppColors.primary,
              opacity: 0.052,
              scale: 2.2,
            ),
          ),

          // Content Tab with Smooth Fade Transition
          TweenAnimationBuilder<double>(
            key: ValueKey<int>(currentIdx),
            tween: Tween<double>(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: child,
              );
            },
            child: IndexedStack(
              index: currentIdx,
              children: _tabs,
            ),
          ),

          // Floating Curved Bottom Navigation Bar (DANA & iOS Modern Style)
          Positioned(
            left: 16,
            right: 16,
            bottom: MediaQuery.of(context).padding.bottom > 0
                ? MediaQuery.of(context).padding.bottom + 8
                : 12,
            child: Container(
              height: 68,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.96),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: const Color(0xFFE2E8F0).withValues(alpha: 0.8),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF064E3B).withValues(alpha: 0.12),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(
                    index: 0,
                    icon: Icons.home_rounded,
                    label: 'Beranda',
                  ),
                  _buildNavItem(
                    index: 1,
                    icon: Icons.groups_rounded,
                    label: 'Santri',
                  ),
                  _buildNavItem(
                    index: 2,
                    icon: Icons.account_balance_wallet_rounded,
                    label: 'Keuangan',
                  ),
                  _buildNavItem(
                    index: 3,
                    icon: Icons.person_rounded,
                    label: 'Profil',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final isSelected = appState.currentNavIndex == index;

    return GestureDetector(
      onTap: () => appState.setNavIndex(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFFD1FAE5)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              size: 22,
              color: isSelected
                  ? AppColors.primary
                  : const Color(0xFF94A3B8),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.manrope(
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected
                  ? AppColors.primary
                  : const Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }
}
