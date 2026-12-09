import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_transitions.dart';
import '../../../models/santri_model.dart';
import '../../../models/transaction_model.dart';
import '../../../widgets/currency_helper.dart';
import '../../../widgets/ornaments/islamic_ornament.dart';
import '../../../state/app_state.dart';

class KwitansiDialog extends StatelessWidget {
  final TransactionModel transaction;
  final SantriModel santri;

  const KwitansiDialog({
    super.key,
    required this.transaction,
    required this.santri,
  });

  static void show(
    BuildContext context, {
    required TransactionModel transaction,
    required SantriModel santri,
  }) {
    showDialog(
      context: context,
      barrierDismissible: true,
      animationStyle: AppTransitions.dialog,
      builder: (_) => KwitansiDialog(
        transaction: transaction,
        santri: santri,
      ),
    );
  }

  List<Map<String, dynamic>> _getBreakdownItems() {
    if (transaction.type == TransactionType.billPayment) {
      final appState = AppState();
      final matchingBills = appState.bills
          .where((b) => b.invoiceNumber == transaction.referenceNo)
          .toList();

      if (matchingBills.isNotEmpty && matchingBills.first.items.isNotEmpty) {
        return matchingBills.first.items
            .map((i) => {
                  'name': i.title,
                  'amount': i.amount,
                })
            .toList();
      }

      // Default breakdown based on educational structure
      if (transaction.amount >= 600000) {
        final isDaffa = santri.id == 'daffa';
        final syahriah = 250000;
        final spp = isDaffa ? 200000 : 150000;
        final asrama = transaction.amount - (syahriah + spp);
        return [
          {
            'name': 'Iuran Syahriah Pondok & Diniyah',
            'amount': syahriah,
          },
          {
            'name': isDaffa
                ? 'SPP Madrasah Aliyah (KBM & Lab)'
                : 'SPP Madrasah Tsanawiyah Putri',
            'amount': spp,
          },
          {
            'name': 'Fasilitas Makan & Kebersihan Asrama',
            'amount': asrama > 0 ? asrama : 200000,
          },
        ];
      } else {
        return [
          {
            'name': 'Iuran Pokok Syahriah & SPP',
            'amount': transaction.amount,
          },
        ];
      }
    } else {
      // Top-Up Breakdown
      return [
        {
          'name': 'Pengisian Saldo KTS Smart Pay',
          'amount': transaction.amount,
        },
        {
          'name': 'Biaya Administrasi & Layanan Sistem',
          'amount': 0,
        },
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final isTopUp = transaction.type == TransactionType.topUp;
    final isSuccess = transaction.status == TransactionStatus.success;
    final isPending = transaction.status == TransactionStatus.pending;
    final items = _getBreakdownItems();

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 420),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.25),
              blurRadius: 25,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 1. Pesantren Header Banner
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isPending
                          ? [
                              const Color(0xFF78350F),
                              const Color(0xFF92400E),
                              const Color(0xFFB45309),
                            ]
                          : [
                              const Color(0xFF022B1F),
                              const Color(0xFF064E3B),
                              const Color(0xFF047857),
                            ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Stack(
                    children: [
                      // Islamic watermark
                      const Positioned.fill(
                        child: IslamicWatermarkBackground(
                          color: Color(0xFFFDE68A),
                          opacity: 0.12,
                          scale: 2.3,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
                        child: Column(
                          children: [
                            Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                          Colors.black.withValues(alpha: 0.15),
                                      blurRadius: 6,
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Icons.account_balance_rounded,
                                  color: isPending
                                      ? const Color(0xFFB45309)
                                      : AppColors.primary,
                                  size: 22,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'PONDOK PESANTREN MIFTAHUL ULUM',
                                    style: GoogleFonts.manrope(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.8,
                                      color: const Color(0xFFFDE68A),
                                    ),
                                  ),
                                  Text(
                                    'PANYEPPEN - PAMEKASAN',
                                    style: GoogleFonts.manrope(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    'Biro Keuangan & Administrasi Santri',
                                    style: GoogleFonts.manrope(
                                      fontSize: 8.5,
                                      color: Colors.white70,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          IconButton(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            icon: const Icon(Icons.close_rounded,
                                color: Colors.white, size: 20),
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFBBF24).withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color(0xFFFBBF24)
                                .withValues(alpha: 0.5),
                          ),
                        ),
                        child: Text(
                          isTopUp
                              ? 'KWITANSI RESMI TOP-UP SALDO KTS'
                              : 'KWITANSI RESMI TANDA TERIMA PEMBAYARAN',
                          style: GoogleFonts.manrope(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.6,
                            color: const Color(0xFFFDE68A),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

                // 2. Receipt Body Content
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Reference & Status Stamp Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'NOMOR KWITANSI / REFERENSI',
                                style: GoogleFonts.manrope(
                                  fontSize: 8.5,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF64748B),
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Row(
                                children: [
                                  Text(
                                    transaction.referenceNo,
                                    style: GoogleFonts.robotoMono(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  InkWell(
                                    onTap: () {
                                      Clipboard.setData(ClipboardData(
                                          text: transaction.referenceNo));
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              'Nomor kwitansi berhasil disalin.'),
                                          duration: Duration(seconds: 2),
                                          backgroundColor: AppColors.primary,
                                        ),
                                      );
                                    },
                                    child: const Icon(
                                      Icons.copy_rounded,
                                      size: 13,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          // Stamp Badge (Dynamic: TERVERIFIKASI / MENUNGGU VERIFIKASI)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 9, vertical: 4),
                            decoration: BoxDecoration(
                              color: isSuccess
                                  ? const Color(0xFFECFDF5)
                                  : (isPending
                                      ? const Color(0xFFFEF3C7)
                                      : const Color(0xFFFFF1F2)),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: isSuccess
                                  ? const Color(0xFF047857)
                                  : (isPending
                                      ? const Color(0xFFF59E0B)
                                      : const Color(0xFFE11D48)),
                                width: 1.5,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isSuccess
                                      ? Icons.verified_rounded
                                      : (isPending
                                          ? Icons.hourglass_top_rounded
                                          : Icons.cancel_rounded),
                                  size: 13,
                                  color: isSuccess
                                      ? const Color(0xFF047857)
                                      : (isPending
                                          ? const Color(0xFFB45309)
                                          : const Color(0xFFE11D48)),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  isSuccess
                                      ? 'TERVERIFIKASI & SAH'
                                      : (isPending
                                          ? 'MENUNGGU VERIFIKASI'
                                          : 'DITOLAK'),
                                  style: GoogleFonts.manrope(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 0.5,
                                    color: isSuccess
                                        ? const Color(0xFF047857)
                                        : (isPending
                                            ? const Color(0xFFB45309)
                                            : const Color(0xFFE11D48)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      const Divider(height: 1, color: Color(0xFFE2E8F0)),
                      const SizedBox(height: 10),

                      // Information Grid
                      _buildReceiptRow('Status Transaksi',
                          isSuccess
                              ? 'Terverifikasi (Lunas & Sah)'
                              : (isPending
                                  ? 'Menunggu Verifikasi Kasir'
                                  : 'Ditolak / Gagal'),
                          valueColor: isSuccess
                              ? const Color(0xFF047857)
                              : (isPending
                                  ? const Color(0xFFB45309)
                                  : const Color(0xFFE11D48)),
                          isBold: true),
                      const SizedBox(height: 6),
                      _buildReceiptRow('Telah Diterima Dari',
                          'Mat Sawi (Wali Santri Utama)'),
                      const SizedBox(height: 6),
                      _buildReceiptRow(
                          'Nama Santri', '${santri.name} (NIS: ${santri.nis})'),
                      const SizedBox(height: 6),
                      _buildReceiptRow('Kelas / Jenjang',
                          '${santri.grade} • ${santri.diniyahClass}'),
                      const SizedBox(height: 6),
                      _buildReceiptRow(
                          'Untuk Pembayaran', transaction.title,
                          isHighlight: true),
                      const SizedBox(height: 6),
                      _buildReceiptRow('Pos Keuangan', transaction.category),
                      const SizedBox(height: 6),
                      _buildReceiptRow('Kanal Pembayaran',
                          transaction.bankName ?? 'Bank Syariah Indonesia (BSI)'),
                      const SizedBox(height: 6),
                      _buildReceiptRow('Tanggal & Waktu', transaction.date),
                      const SizedBox(height: 12),

                      // RINCIAN POS PEMBAYARAN
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'RINCIAN POS PEMBAYARAN',
                                  style: GoogleFonts.manrope(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.6,
                                    color: const Color(0xFF64748B),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 1.5),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryFixed,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    '${items.length} Pos Rincian',
                                    style: GoogleFonts.manrope(
                                      fontSize: 8.5,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Divider(height: 1, color: Color(0xFFE2E8F0)),
                            const SizedBox(height: 6),
                            ...items.map((item) {
                              final amount = item['amount'] as int;
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 2.5),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item['name'] as String,
                                        style: GoogleFonts.manrope(
                                          fontSize: 10.5,
                                          color: const Color(0xFF334155),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      amount == 0
                                          ? 'Gratis (Rp 0)'
                                          : CurrencyHelper.format(amount),
                                      style: GoogleFonts.robotoMono(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w700,
                                        color: amount == 0
                                            ? const Color(0xFF047857)
                                            : const Color(0xFF0F172A),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                            const SizedBox(height: 6),
                            const Divider(height: 1, color: Color(0xFFE2E8F0)),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Subtotal Pos',
                                  style: GoogleFonts.manrope(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF64748B),
                                  ),
                                ),
                                Text(
                                  CurrencyHelper.format(transaction.amount),
                                  style: GoogleFonts.robotoMono(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF334155),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Nominal & Terbilang Box
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isPending
                              ? const Color(0xFFFFFBEB)
                              : const Color(0xFFF0FDF4),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isPending
                                ? const Color(0xFFFDE68A)
                                : const Color(0xFFA7F3D0),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'TOTAL PEMBAYARAN',
                              style: GoogleFonts.manrope(
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                color: isPending
                                    ? const Color(0xFF92400E)
                                    : const Color(0xFF065F46),
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              CurrencyHelper.format(transaction.amount),
                              style: GoogleFonts.manrope(
                                fontSize: 19,
                                fontWeight: FontWeight.w900,
                                color: isPending
                                    ? const Color(0xFFB45309)
                                    : AppColors.primary,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Terbilang: "${CurrencyHelper.terbilang(transaction.amount)}"',
                              style: GoogleFonts.manrope(
                                fontSize: 10,
                                fontStyle: FontStyle.italic,
                                color: const Color(0xFF334155),
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Signature & QR Seal Row
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isPending
                              ? const Color(0xFFFFFDF5)
                              : const Color(0xFFF0FDF4),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isPending
                                ? const Color(0xFFFDE68A)
                                : const Color(0xFFA7F3D0),
                          ),
                        ),
                        child: Row(
                          children: [
                            // QR Code
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border:
                                    Border.all(color: const Color(0xFFCBD5E1)),
                              ),
                              child: QrImageView(
                                data:
                                    'PPMU-VERIFIED|${transaction.referenceNo}|${santri.nis}|${transaction.amount}|${isSuccess ? 'VALID' : 'PENDING'}',
                                size: 52,
                                padding: EdgeInsets.zero,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Panyeppen, Pamekasan',
                                    style: GoogleFonts.manrope(
                                      fontSize: 9,
                                      color: const Color(0xFF64748B),
                                    ),
                                  ),
                                  Text(
                                    isSuccess
                                        ? 'Petugas Kasir Keuangan:'
                                        : 'Antrean Verifikasi:',
                                    style: GoogleFonts.manrope(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF0F172A),
                                    ),
                                  ),
                                  Text(
                                    transaction.verifierName ??
                                        (isSuccess
                                            ? 'Ust. Ahmad Fauzi (Kasir PPMU)'
                                            : 'Kasir Biro Keuangan PPMU'),
                                    style: GoogleFonts.manrope(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                      color: isPending
                                          ? const Color(0xFFB45309)
                                          : AppColors.primary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Row(
                                    children: [
                                      Icon(
                                        isSuccess
                                            ? Icons.verified_user_rounded
                                            : Icons.hourglass_top_rounded,
                                        size: 11,
                                        color: isSuccess
                                            ? const Color(0xFF047857)
                                            : const Color(0xFFB45309),
                                      ),
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          isSuccess
                                              ? 'Otentikasi Digital Sah PPMU'
                                              : 'Menunggu Mutasi Rekening',
                                          style: GoogleFonts.manrope(
                                            fontSize: 8.5,
                                            fontWeight: FontWeight.bold,
                                            color: isSuccess
                                                ? const Color(0xFF047857)
                                                : const Color(0xFFB45309),
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () => Navigator.of(context).pop(),
                              icon: const Icon(Icons.arrow_back_rounded,
                                  size: 15),
                              label: const Text('Tutup'),
                              style: OutlinedButton.styleFrom(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.of(context).pop();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Kwitansi resmi ${transaction.referenceNo} berhasil diunduh (PDF).',
                                    ),
                                    backgroundColor: AppColors.primary,
                                    duration: const Duration(seconds: 3),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.download_rounded, size: 15),
                              label: const Text('Unduh Kwitansi (PDF)'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isPending
                                    ? const Color(0xFFB45309)
                                    : AppColors.primary,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildReceiptRow(
    String label,
    String value, {
    bool isHighlight = false,
    Color? valueColor,
    bool isBold = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.manrope(
            fontSize: 10,
            color: const Color(0xFF64748B),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: GoogleFonts.manrope(
              fontSize: 10.5,
              fontWeight:
                  (isHighlight || isBold) ? FontWeight.bold : FontWeight.w600,
              color: valueColor ??
                  (isHighlight
                      ? AppColors.primary
                      : const Color(0xFF1E293B)),
            ),
          ),
        ),
      ],
    );
  }
}
