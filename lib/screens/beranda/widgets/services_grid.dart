import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';

class ServiceItemData {
  final String label;
  final IconData icon;
  final Color bgColor;
  final Color iconColor;
  final String? badgeText;
  final bool hasDot;
  final VoidCallback onTap;

  const ServiceItemData({
    required this.label,
    required this.icon,
    required this.bgColor,
    required this.iconColor,
    this.badgeText,
    this.hasDot = false,
    required this.onTap,
  });
}

class ServicesGrid extends StatelessWidget {
  final VoidCallback onOpenSantri;
  final VoidCallback onOpenKeuangan;
  final VoidCallback onOpenTagihan;
  final VoidCallback onOpenPresensi;
  final VoidCallback onOpenPerizinan;
  final VoidCallback onOpenTopUp;
  final VoidCallback onOpenDisiplin;
  final VoidCallback onOpenAllServices;

  const ServicesGrid({
    super.key,
    required this.onOpenSantri,
    required this.onOpenKeuangan,
    required this.onOpenTagihan,
    required this.onOpenPresensi,
    required this.onOpenPerizinan,
    required this.onOpenTopUp,
    required this.onOpenDisiplin,
    required this.onOpenAllServices,
  });

  @override
  Widget build(BuildContext context) {
    final services = [
      ServiceItemData(
        label: 'Anak Saya',
        icon: Icons.groups_rounded,
        bgColor: const Color(0xFFECFDF5),
        iconColor: const Color(0xFF065F46),
        onTap: onOpenSantri,
      ),
      ServiceItemData(
        label: 'Keuangan',
        icon: Icons.account_balance_wallet_rounded,
        bgColor: const Color(0xFFEEF2FF),
        iconColor: const Color(0xFF4338CA),
        onTap: onOpenKeuangan,
      ),
      ServiceItemData(
        label: 'Tagihan',
        icon: Icons.receipt_long_rounded,
        bgColor: const Color(0xFFFFF1F2),
        iconColor: const Color(0xFFE11D48),
        badgeText: '1',
        onTap: onOpenTagihan,
      ),
      ServiceItemData(
        label: 'Presensi',
        icon: Icons.event_available_rounded,
        bgColor: const Color(0xFFECFDF5),
        iconColor: const Color(0xFF065F46),
        hasDot: true,
        onTap: onOpenPresensi,
      ),
      ServiceItemData(
        label: 'Perizinan',
        icon: Icons.assignment_outlined,
        bgColor: const Color(0xFFFFFBEB),
        iconColor: const Color(0xFFB45309),
        onTap: onOpenPerizinan,
      ),
      ServiceItemData(
        label: 'Top-Up',
        icon: Icons.add_card_rounded,
        bgColor: const Color(0xFFECFEFF),
        iconColor: const Color(0xFF0E7490),
        onTap: onOpenTopUp,
      ),
      ServiceItemData(
        label: 'Disiplin',
        icon: Icons.shield_rounded,
        bgColor: const Color(0xFFFAF5FF),
        iconColor: const Color(0xFF7E22CE),
        onTap: onOpenDisiplin,
      ),
      ServiceItemData(
        label: 'Lihat Semua',
        icon: Icons.grid_view_rounded,
        bgColor: const Color(0xFF064E3B),
        iconColor: const Color(0xFFFDE68A),
        hasDot: true,
        onTap: onOpenAllServices,
      ),
    ];

    return Column(
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    'LAYANAN TERPADU',
                    style: GoogleFonts.manrope(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                      color: const Color(0xFF334155),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD1FAE5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'Populer',
                      style: GoogleFonts.manrope(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF065F46),
                      ),
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: onOpenAllServices,
                child: Row(
                  children: [
                    Text(
                      'Lihat Semua',
                      style: GoogleFonts.manrope(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 2),
                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 16,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),

        // 4x2 Grid Container - Minimalist & Compact
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFF1F5F9)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: GridView.builder(
            itemCount: services.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 8,
              crossAxisSpacing: 4,
              childAspectRatio: 1.02,
            ),
            itemBuilder: (context, idx) {
              final item = services[idx];
              final isAll = idx == 7;

              return InkWell(
                onTap: item.onTap,
                borderRadius: BorderRadius.circular(12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: item.bgColor,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isAll
                                  ? const Color(0xFF047857)
                                  : item.iconColor.withValues(alpha: 0.15),
                            ),
                            boxShadow: isAll
                                ? [
                                    BoxShadow(
                                      color: const Color(0xFF064E3B)
                                          .withValues(alpha: 0.18),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    )
                                  ]
                                : null,
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            item.icon,
                            color: item.iconColor,
                            size: 19,
                          ),
                        ),
                        if (item.badgeText != null)
                          Positioned(
                            top: -3,
                            right: -3,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 4, vertical: 1),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF43F5E),
                                borderRadius: BorderRadius.circular(8),
                                border:
                                    Border.all(color: Colors.white, width: 1.2),
                              ),
                              child: Text(
                                item.badgeText!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        if (item.hasDot)
                          Positioned(
                            top: -1,
                            right: -1,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFBBF24),
                                shape: BoxShape.circle,
                                border:
                                    Border.all(color: Colors.white, width: 1.2),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.label,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.manrope(
                        fontSize: 9.5,
                        fontWeight:
                            isAll ? FontWeight.bold : FontWeight.w600,
                        color: isAll
                            ? AppColors.primary
                            : const Color(0xFF334155),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
