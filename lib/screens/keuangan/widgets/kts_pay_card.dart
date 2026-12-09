import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';
import '../../../models/santri_model.dart';
import '../../../widgets/currency_helper.dart';
import '../../../widgets/kts_barcode_dialog.dart';
import '../../../widgets/ornaments/islamic_ornament.dart';

class KtsPayCard extends StatelessWidget {
  final SantriModel santri;
  final bool isSaldoVisible;
  final VoidCallback onToggleSaldo;
  final VoidCallback onTopUp;
  final VoidCallback onTagihan;
  final VoidCallback onTransaksi;
  final VoidCallback onLimit;

  const KtsPayCard({
    super.key,
    required this.santri,
    required this.isSaldoVisible,
    required this.onToggleSaldo,
    required this.onTopUp,
    required this.onTagihan,
    required this.onTransaksi,
    required this.onLimit,
  });

  @override
  Widget build(BuildContext context) {
    final isDaffa = santri.id == 'daffa';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: isDaffa
                ? const Color(0xFF064E3B).withValues(alpha: 0.28)
                : const Color(0xFF78350F).withValues(alpha: 0.28),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: isDaffa
                  ? const Color(0xFFFDE68A).withValues(alpha: 0.3)
                  : const Color(0xFFFDBA74).withValues(alpha: 0.3),
              width: 1.2,
            ),
            gradient: isDaffa
                ? const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF022B1F),
                      Color(0xFF044332),
                      Color(0xFF064E3B),
                    ],
                  )
                : const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF451A03),
                      Color(0xFF78350F),
                      Color(0xFF9A3412),
                    ],
                  ),
          ),
          child: Stack(
            children: [
              // Subtle Islamic Geometric Watermark
              Positioned.fill(
                child: IslamicWatermarkBackground(
                  color: isDaffa
                      ? const Color(0xFFFDE68A)
                      : const Color(0xFFFDBA74),
                  opacity: 0.11,
                  scale: 2.6,
                ),
              ),

              // Foreground card content
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
          // Top Row: Avatar + Name + Contactless chip
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFF34D399),
                              width: 2,
                            ),
                          ),
                          child: ClipOval(
                            child: Image.network(
                              santri.photoUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (ctx, err, stack) => Container(
                                color: AppColors.primaryContainer,
                                alignment: Alignment.center,
                                child: Text(
                                  santri.nickname[0],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: Color(0xFF34D399),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  santri.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.manrope(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.verified_rounded,
                                size: 15,
                                color: Color(0xFF34D399),
                              ),
                            ],
                          ),
                          Text(
                            santri.grade,
                            style: GoogleFonts.manrope(
                              fontSize: 11,
                              color: Colors.white.withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () => KtsBarcodeDialog.show(context, santri: santri),
                    borderRadius: BorderRadius.circular(6),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.contactless_rounded,
                            size: 16, color: Color(0xFFA7F3D0)),
                        const SizedBox(width: 4),
                        Text(
                          'KTS SMART PAY',
                          style: GoogleFonts.manrope(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                            color: const Color(0xFFA7F3D0),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.secondaryFixed,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '1 Tagihan Baru',
                      style: GoogleFonts.manrope(
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        color: AppColors.onSecondaryFixed,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Saldo Row
          Row(
            children: [
              Text(
                'Saldo Tabungan & Saku Santri',
                style: GoogleFonts.manrope(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFFA7F3D0),
                ),
              ),
              const SizedBox(width: 6),
              GestureDetector(
                onTap: onToggleSaldo,
                child: Icon(
                  isSaldoVisible
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  size: 16,
                  color: const Color(0xFFA7F3D0),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                isSaldoVisible
                    ? CurrencyHelper.format(santri.balance)
                    : 'Rp ••••••••',
                style: GoogleFonts.newsreader(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.5,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                'IDR',
                style: GoogleFonts.manrope(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFA7F3D0),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),

          // Card Bottom Identifier with "Lihat Barcode" action
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  'NIS: ${santri.nis}  •  VA BCA / Mandiri',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.robotoMono(
                    fontSize: 10,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => KtsBarcodeDialog.show(context, santri: santri),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: const Color(0xFFFDE68A).withValues(alpha: 0.5),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.qr_code_scanner_rounded,
                          size: 13,
                          color: Color(0xFFFDE68A),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Barcode KTS',
                          style: GoogleFonts.manrope(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFFFDE68A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // 4 Quick Action Buttons
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(
                  icon: Icons.add_card_rounded,
                  label: 'Top-Up',
                  bgColor: Colors.white.withValues(alpha: 0.15),
                  iconColor: Colors.white,
                  onTap: onTopUp,
                ),
                _buildActionButton(
                  icon: Icons.receipt_long_rounded,
                  label: 'Tagihan',
                  bgColor: AppColors.secondaryContainer,
                  iconColor: Colors.white,
                  onTap: onTagihan,
                ),
                _buildActionButton(
                  icon: Icons.history_rounded,
                  label: 'Mutasi',
                  bgColor: Colors.white.withValues(alpha: 0.15),
                  iconColor: Colors.white,
                  onTap: onTransaksi,
                ),
                _buildActionButton(
                  icon: Icons.tune_rounded,
                  label: 'Limit Saku',
                  bgColor: Colors.white.withValues(alpha: 0.15),
                  iconColor: Colors.white,
                  onTap: onLimit,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
),
),
),
);
}

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color bgColor,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: bgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.manrope(
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.95),
            ),
          ),
        ],
      ),
    );
  }
}
