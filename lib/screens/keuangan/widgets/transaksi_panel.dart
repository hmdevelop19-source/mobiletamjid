import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';
import '../../../models/santri_model.dart';
import '../../../models/transaction_model.dart';
import '../../../widgets/currency_helper.dart';
import 'kwitansi_dialog.dart';

class TransaksiPanel extends StatefulWidget {
  final List<TransactionModel> transactions;
  final SantriModel santri;
  final ValueChanged<TransactionModel>? onSelectTransaction;

  const TransaksiPanel({
    super.key,
    required this.transactions,
    required this.santri,
    this.onSelectTransaction,
  });

  @override
  State<TransaksiPanel> createState() => _TransaksiPanelState();
}

class _TransaksiPanelState extends State<TransaksiPanel> {
  // 0: Semua, 1: Terverifikasi, 2: Menunggu Verifikasi, 3: Tagihan SPP, 4: Top-Up
  int _filterIndex = 0;

  @override
  Widget build(BuildContext context) {
    final allTrx = widget.transactions;

    final verifiedCount =
        allTrx.where((t) => t.status == TransactionStatus.success).length;
    final pendingCount =
        allTrx.where((t) => t.status == TransactionStatus.pending).length;
    final billCount = allTrx
        .where((t) => t.type == TransactionType.billPayment)
        .length;
    final topUpCount =
        allTrx.where((t) => t.type == TransactionType.topUp).length;

    final filtered = allTrx.where((t) {
      if (_filterIndex == 1) {
        return t.status == TransactionStatus.success;
      } else if (_filterIndex == 2) {
        return t.status == TransactionStatus.pending;
      } else if (_filterIndex == 3) {
        return t.type == TransactionType.billPayment;
      } else if (_filterIndex == 4) {
        return t.type == TransactionType.topUp;
      }
      return true;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Riwayat Transaksi & Kwitansi',
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                Text(
                  'Tagihan SPP & Top-Up Saldo KTS Smart Pay',
                  style: GoogleFonts.manrope(
                    fontSize: 10.5,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.primaryFixed,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${filtered.length} Transaksi',
                style: GoogleFonts.manrope(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Filter Pills: Status & Categories
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildFilterChip(0, 'Semua (${allTrx.length})'),
              const SizedBox(width: 8),
              _buildFilterChip(1, 'Terverifikasi ($verifiedCount)',
                  accentColor: const Color(0xFF047857)),
              const SizedBox(width: 8),
              _buildFilterChip(2, 'Menunggu ($pendingCount)',
                  accentColor: const Color(0xFFB45309)),
              const SizedBox(width: 8),
              _buildFilterChip(3, 'Tagihan SPP ($billCount)'),
              const SizedBox(width: 8),
              _buildFilterChip(4, 'Top-Up Saldo ($topUpCount)'),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Notice Tap Kwitansi
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFECFDF5),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFA7F3D0)),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.receipt_rounded,
                size: 16,
                color: Color(0xFF047857),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Ketuk transaksi untuk melihat Kwitansi Pembayaran Resmi dan status verifikasinya.',
                  style: GoogleFonts.manrope(
                    fontSize: 10.5,
                    color: const Color(0xFF047857),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Transaction Cards List
        if (filtered.isEmpty)
          Container(
            padding: const EdgeInsets.all(28),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.receipt_long_outlined,
                  size: 38,
                  color: Color(0xFF94A3B8),
                ),
                const SizedBox(height: 8),
                Text(
                  'Belum ada transaksi pada kategori ini.',
                  style: GoogleFonts.manrope(
                    color: const Color(0xFF64748B),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          )
        else
          ListView.separated(
            itemCount: filtered.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (ctx, i) {
              final trx = filtered[i];
              final isBill = trx.type == TransactionType.billPayment;
              final isPending = trx.status == TransactionStatus.pending;

              return Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  onTap: () {
                    KwitansiDialog.show(
                      context,
                      transaction: trx,
                      santri: widget.santri,
                    );
                    widget.onSelectTransaction?.call(trx);
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isPending
                            ? const Color(0xFFF59E0B).withValues(alpha: 0.6)
                            : const Color(0xFFE2E8F0),
                        width: isPending ? 1.5 : 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: isPending
                              ? const Color(0xFFF59E0B).withValues(alpha: 0.08)
                              : Colors.black.withValues(alpha: 0.02),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top row: Type Icon + Title + Status Badge
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: isBill
                                    ? const Color(0xFFFEF3C7)
                                    : const Color(0xFFECFDF5),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                isBill
                                    ? Icons.receipt_long_rounded
                                    : Icons.add_card_rounded,
                                color: isBill
                                    ? const Color(0xFFB45309)
                                    : const Color(0xFF047857),
                                size: 19,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    trx.title,
                                    style: GoogleFonts.manrope(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF1E293B),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${trx.referenceNo} • ${trx.date.split(',')[0]}',
                                    style: GoogleFonts.manrope(
                                      fontSize: 10,
                                      color: const Color(0xFF64748B),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            // Status Badge
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3.5),
                              decoration: BoxDecoration(
                                color: isPending
                                    ? const Color(0xFFFEF3C7)
                                    : const Color(0xFFD1FAE5),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: isPending
                                      ? const Color(0xFFFDE68A)
                                      : const Color(0xFFA7F3D0),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    isPending
                                        ? Icons.hourglass_top_rounded
                                        : Icons.check_circle_rounded,
                                    size: 11,
                                    color: isPending
                                        ? const Color(0xFFB45309)
                                        : const Color(0xFF047857),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    isPending
                                        ? 'Menunggu Verifikasi'
                                        : 'Terverifikasi (Lunas)',
                                    style: GoogleFonts.manrope(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.bold,
                                      color: isPending
                                          ? const Color(0xFFB45309)
                                          : const Color(0xFF047857),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        // Middle status description row
                        Row(
                          children: [
                            Icon(
                              isPending
                                  ? Icons.pending_actions_rounded
                                  : Icons.verified_user_rounded,
                              size: 12,
                              color: isPending
                                  ? const Color(0xFFD97706)
                                  : const Color(0xFF059669),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                isPending
                                    ? 'Menunggu pencocokan mutasi kasir pesantren'
                                    : 'Lunas & sah • ${trx.verifierName ?? "Kasir PPMU"}',
                                style: GoogleFonts.manrope(
                                  fontSize: 9.5,
                                  color: isPending
                                      ? const Color(0xFFB45309)
                                      : const Color(0xFF047857),
                                  fontWeight: FontWeight.w500,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Divider(height: 1, color: Color(0xFFF1F5F9)),
                        const SizedBox(height: 10),

                        // Bottom row: Amount & "Lihat Kwitansi" Action
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Total Nominal',
                                  style: GoogleFonts.manrope(
                                    fontSize: 9.5,
                                    color: const Color(0xFF94A3B8),
                                  ),
                                ),
                                Text(
                                  CurrencyHelper.format(trx.amount),
                                  style: GoogleFonts.manrope(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w900,
                                    color: isPending
                                        ? const Color(0xFFB45309)
                                        : AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: isPending
                                    ? const Color(0xFFFEF3C7)
                                    : AppColors.surfaceContainerLow,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.receipt_long_rounded,
                                    size: 13,
                                    color: isPending
                                        ? const Color(0xFFB45309)
                                        : AppColors.primary,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    isPending
                                        ? 'Lihat Kwitansi Sementara'
                                        : 'Lihat Kwitansi Sah',
                                    style: GoogleFonts.manrope(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: isPending
                                          ? const Color(0xFFB45309)
                                          : AppColors.primary,
                                    ),
                                  ),
                                  const SizedBox(width: 2),
                                  Icon(
                                    Icons.chevron_right_rounded,
                                    size: 14,
                                    color: isPending
                                        ? const Color(0xFFB45309)
                                        : AppColors.primary,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }

  Widget _buildFilterChip(int index, String label, {Color? accentColor}) {
    final isSelected = _filterIndex == index;

    return GestureDetector(
      onTap: () => setState(() => _filterIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected
              ? (accentColor ?? AppColors.primary)
              : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected
                ? (accentColor ?? AppColors.primary)
                : const Color(0xFFCBD5E1),
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: (accentColor ?? AppColors.primary)
                        .withValues(alpha: 0.25),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: GoogleFonts.manrope(
            fontSize: 11,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
            color: isSelected ? Colors.white : const Color(0xFF475569),
          ),
        ),
      ),
    );
  }
}
