import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_transitions.dart';
import '../../../state/app_state.dart';

class AllServicesModal extends StatelessWidget {
  const AllServicesModal({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      sheetAnimationStyle: AppTransitions.bottomSheet,
      builder: (_) => const AllServicesModal(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppState();

    return Container(
      height: MediaQuery.of(context).size.height * 0.84,
      decoration: const BoxDecoration(
        color: Color(0xFFF8FAFC),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Drag Handle Pill
          Center(
            child: Container(
              width: 32,
              height: 3.5,
              margin: const EdgeInsets.only(top: 8, bottom: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFCBD5E1),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 2, 12, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.grid_view_rounded,
                        color: Color(0xFFFDE68A),
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Semua Layanan SIMTREN',
                          style: GoogleFonts.manrope(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF0F172A),
                          ),
                        ),
                        Text(
                          'Portal Terpadu PPMU Panyeppen',
                          style: GoogleFonts.manrope(
                            fontSize: 10.5,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Material(
                  color: const Color(0xFFF1F5F9),
                  shape: const CircleBorder(),
                  child: InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    customBorder: const CircleBorder(),
                    child: const Padding(
                      padding: EdgeInsets.all(6),
                      child: Icon(
                        Icons.close_rounded,
                        size: 17,
                        color: Color(0xFF475569),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1, color: Color(0xFFE2E8F0)),

          // Scrollable Services Categories with Clean Symmetrical Cards
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category 1: Kesiswaan & Akademik (8 Menu - 2x4 Full Grid)
                  _buildCategoryCard(
                    title: 'Akademik & Kesiswaan',
                    accentColor: const Color(0xFF059669),
                    items: [
                      _ServiceItem(
                        icon: Icons.groups_rounded,
                        label: 'Anak Saya',
                        color: const Color(0xFF065F46),
                        bgColor: const Color(0xFFECFDF5),
                        onTap: () {
                          Navigator.of(context).pop();
                          appState.setNavIndex(1);
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.assignment_turned_in_rounded,
                        label: 'e-Rapor',
                        color: const Color(0xFF0284C7),
                        bgColor: const Color(0xFFF0F9FF),
                        onTap: () {
                          Navigator.of(context).pop();
                          appState.setNavIndex(1);
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.event_available_rounded,
                        label: 'Presensi KBM',
                        color: const Color(0xFF059669),
                        bgColor: const Color(0xFFECFDF5),
                        onTap: () {
                          Navigator.of(context).pop();
                          appState.setNavIndex(1);
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.menu_book_rounded,
                        label: 'Tahfidz Qur\'an',
                        color: const Color(0xFFD97706),
                        bgColor: const Color(0xFFFFFBEB),
                        onTap: () {
                          Navigator.of(context).pop();
                          appState.setNavIndex(1);
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.assignment_outlined,
                        label: 'Izin Pulang',
                        color: const Color(0xFFB45309),
                        bgColor: const Color(0xFFFEF3C7),
                        onTap: () {
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Formulir Perizinan Santri dibuka.'),
                              backgroundColor: Color(0xFFB45309),
                            ),
                          );
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.shield_rounded,
                        label: 'Kedisiplinan',
                        color: const Color(0xFF7E22CE),
                        bgColor: const Color(0xFFFAF5FF),
                        onTap: () {
                          Navigator.of(context).pop();
                          appState.setNavIndex(1);
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.calendar_month_rounded,
                        label: 'Jadwal KBM',
                        color: const Color(0xFF0284C7),
                        bgColor: const Color(0xFFF0F9FF),
                        onTap: () {
                          Navigator.of(context).pop();
                          appState.setNavIndex(1);
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.fact_check_rounded,
                        label: 'Ujian Santri',
                        color: const Color(0xFF0D9488),
                        bgColor: const Color(0xFFF0FDFA),
                        onTap: () {
                          Navigator.of(context).pop();
                          appState.setNavIndex(1);
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Category 2: Keuangan & Smart Pay (8 Menu - 2x4 Full Grid)
                  _buildCategoryCard(
                    title: 'Keuangan & Smart Pay',
                    accentColor: const Color(0xFF4338CA),
                    items: [
                      _ServiceItem(
                        icon: Icons.qr_code_2_rounded,
                        label: 'KTS Smart Pay',
                        color: const Color(0xFF4338CA),
                        bgColor: const Color(0xFFEEF2FF),
                        onTap: () {
                          Navigator.of(context).pop();
                          appState.setNavIndex(2);
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.receipt_long_rounded,
                        label: 'Tagihan SPP',
                        color: const Color(0xFFE11D48),
                        bgColor: const Color(0xFFFFF1F2),
                        onTap: () {
                          Navigator.of(context).pop();
                          appState.setNavIndex(2);
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.add_card_rounded,
                        label: 'Top-Up Saldo',
                        color: const Color(0xFF0E7490),
                        bgColor: const Color(0xFFECFEFF),
                        onTap: () {
                          Navigator.of(context).pop();
                          appState.setNavIndex(2);
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.history_rounded,
                        label: 'Riwayat Kwitansi',
                        color: const Color(0xFF475569),
                        bgColor: const Color(0xFFF1F5F9),
                        onTap: () {
                          Navigator.of(context).pop();
                          appState.setNavIndex(2);
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.shopping_bag_outlined,
                        label: 'Belanja Santri',
                        color: const Color(0xFF047857),
                        bgColor: const Color(0xFFECFDF5),
                        onTap: () {
                          Navigator.of(context).pop();
                          appState.setNavIndex(2);
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.tune_rounded,
                        label: 'Limit Harian',
                        color: const Color(0xFFD97706),
                        bgColor: const Color(0xFFFFFBEB),
                        onTap: () {
                          Navigator.of(context).pop();
                          appState.setNavIndex(2);
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.account_balance_rounded,
                        label: 'Virtual Account',
                        color: const Color(0xFF6366F1),
                        bgColor: const Color(0xFFEEF2FF),
                        onTap: () {
                          Navigator.of(context).pop();
                          appState.setNavIndex(2);
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.savings_rounded,
                        label: 'Tabungan Wajib',
                        color: const Color(0xFF059669),
                        bgColor: const Color(0xFFECFDF5),
                        onTap: () {
                          Navigator.of(context).pop();
                          appState.setNavIndex(2);
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Category 3: Pesantren & Informasi (4 Menu - 1x4 Full Grid)
                  _buildCategoryCard(
                    title: 'Pesantren & Informasi Layanan',
                    accentColor: const Color(0xFF047857),
                    items: [
                      _ServiceItem(
                        icon: Icons.campaign_rounded,
                        label: 'Kabar PPMU',
                        color: const Color(0xFF047857),
                        bgColor: const Color(0xFFECFDF5),
                        onTap: () {
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Portal Berita PPMU Panyeppen'),
                              backgroundColor: Color(0xFF047857),
                            ),
                          );
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.calendar_month_rounded,
                        label: 'Kalender Hijriah',
                        color: const Color(0xFF4338CA),
                        bgColor: const Color(0xFFEEF2FF),
                        onTap: () {
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Kalender Akademik & Hari Libur PPMU'),
                              backgroundColor: Color(0xFF4338CA),
                            ),
                          );
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.description_rounded,
                        label: 'Maklumat Pondok',
                        color: const Color(0xFF64748B),
                        bgColor: const Color(0xFFF1F5F9),
                        onTap: () {
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Maklumat & Surat Edaran Pondok Pesantren'),
                              backgroundColor: Color(0xFF475569),
                            ),
                          );
                        },
                      ),
                      _ServiceItem(
                        icon: Icons.support_agent_rounded,
                        label: 'Layanan CS WA',
                        color: const Color(0xFFD97706),
                        bgColor: const Color(0xFFFFFBEB),
                        onTap: () {
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('CS PPMU WhatsApp: +62 812-3456-7890'),
                              backgroundColor: AppColors.primary,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard({
    required String title,
    required Color accentColor,
    required List<_ServiceItem> items,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 9, 10, 9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFE2E8F0).withValues(alpha: 0.8)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 5,
            offset: const Offset(0, 1.5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category Header with pill and count badge
          Row(
            children: [
              Container(
                width: 3,
                height: 13,
                decoration: BoxDecoration(
                  color: accentColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 7),
              Text(
                title,
                style: GoogleFonts.manrope(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.2,
                  color: const Color(0xFF1E293B),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: const Color(0xFFE2E8F0), width: 0.8),
                ),
                child: Text(
                  '${items.length} Menu',
                  style: GoogleFonts.manrope(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),

          // Tightly spaced, perfectly proportioned grid
          GridView.builder(
            itemCount: items.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 4,
              mainAxisSpacing: 6,
              childAspectRatio: 0.98,
            ),
            itemBuilder: (ctx, i) => items[i],
          ),
        ],
      ),
    );
  }
}

class _ServiceItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color bgColor;
  final VoidCallback onTap;

  const _ServiceItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: color.withValues(alpha: 0.16)),
            ),
            alignment: Alignment.center,
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(height: 3.5),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.manrope(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF334155),
              height: 1.12,
            ),
          ),
        ],
      ),
    );
  }
}
