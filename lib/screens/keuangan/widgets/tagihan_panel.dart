import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';
import '../../../models/bill_model.dart';
import '../../../models/santri_model.dart';
import '../../../models/transaction_model.dart';
import '../../../state/app_state.dart';
import '../../../widgets/currency_helper.dart';
import '../bayar_tagihan_screen.dart';
import '../tagihan_status_screen.dart';

class TagihanPanel extends StatelessWidget {
  final List<BillModel> bills;
  final SantriModel santri;
  final ValueChanged<String>? onPayBill;
  final VoidCallback? onResetDemo;

  const TagihanPanel({
    super.key,
    required this.bills,
    required this.santri,
    this.onPayBill,
    this.onResetDemo,
  });

  @override
  Widget build(BuildContext context) {
    final activeBills = bills.where((b) => !b.isPaid).toList();
    final hasPending = activeBills.any((b) => b.isPendingVerification);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Tagihan Aktif & SPP',
              style: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: activeBills.isNotEmpty
                    ? (hasPending
                        ? const Color(0xFFFEF3C7)
                        : const Color(0xFFFFF1F2))
                    : const Color(0xFFECFDF5),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                activeBills.isNotEmpty
                    ? (hasPending
                        ? 'Menunggu Verifikasi'
                        : '${activeBills.length} Perlu Dibayar')
                    : 'Semua Lunas',
                style: GoogleFonts.manrope(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: activeBills.isNotEmpty
                      ? (hasPending
                          ? const Color(0xFFB45309)
                          : const Color(0xFFE11D48))
                      : const Color(0xFF047857),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        if (activeBills.isEmpty)
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            alignment: Alignment.center,
            child: Column(
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: const BoxDecoration(
                    color: Color(0xFFECFDF5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_circle_outline_rounded,
                    color: Color(0xFF047857),
                    size: 32,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Tidak Ada Tagihan Aktif',
                  style: GoogleFonts.newsreader(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Alhamdulillah, seluruh tagihan SPP & syahriah santri telah terlunasi.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.manrope(
                    fontSize: 11.5,
                    color: const Color(0xFF64748B),
                  ),
                ),
                if (onResetDemo != null) ...[
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: onResetDemo,
                    icon: const Icon(Icons.refresh_rounded, size: 16),
                    label: const Text('Simulasi Tagihan Baru'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(color: AppColors.primary),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      textStyle: GoogleFonts.manrope(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          )
        else
          ...activeBills.map((bill) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: const Color(0xFFFE932C).withValues(alpha: 0.4),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Invoice header
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              bill.title,
                              style: GoogleFonts.manrope(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF1E293B),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'No. Ref: ${bill.invoiceNumber}',
                              style: GoogleFonts.robotoMono(
                                fontSize: 10,
                                color: const Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3.5),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF3C7),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: bill.isPendingVerification
                                ? const Color(0xFFF59E0B)
                                : const Color(0xFFFDE68A),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (bill.isPendingVerification) ...[
                              const Icon(Icons.hourglass_top_rounded,
                                  size: 10, color: Color(0xFFB45309)),
                              const SizedBox(width: 3),
                            ],
                            Text(
                              bill.isPendingVerification
                                  ? 'Menunggu Verifikasi'
                                  : 'Jatuh Tempo: ${bill.dueDate}',
                              style: GoogleFonts.manrope(
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFFB45309),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Items breakdown
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: bill.items.map((it) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  it.title,
                                  style: GoogleFonts.manrope(
                                    fontSize: 11,
                                    color: const Color(0xFF475569),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                CurrencyHelper.format(it.amount),
                                style: GoogleFonts.manrope(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF1E293B),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Total & Pay Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Total Pembayaran',
                              style: GoogleFonts.manrope(
                                fontSize: 10.5,
                                color: const Color(0xFF64748B),
                              ),
                            ),
                            Text(
                              CurrencyHelper.format(bill.totalAmount),
                              style: GoogleFonts.manrope(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton.icon(
                        onPressed: () {
                          if (bill.isPendingVerification) {
                            final appState = AppState();
                            final trxList = appState.transactions
                                .where((t) =>
                                    t.referenceNo == bill.invoiceNumber)
                                .toList();
                            final trx = trxList.isNotEmpty
                                ? trxList.first
                                : TransactionModel(
                                    id: 'pay-pending',
                                    referenceNo: bill.invoiceNumber,
                                    title: 'Pembayaran ${bill.title}',
                                    category: 'Tagihan SPP & Syahriah',
                                    amount: bill.totalAmount,
                                    date: 'Hari ini',
                                    type: TransactionType.billPayment,
                                    status: TransactionStatus.pending,
                                    santriId: bill.santriId,
                                    bankName:
                                        'Transfer Bank Syariah Indonesia (BSI)',
                                  );

                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => TagihanStatusScreen(
                                  transaction: trx,
                                  bill: bill,
                                  santri: santri,
                                  initialPendingState: true,
                                ),
                              ),
                            );
                          } else {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => BayarTagihanScreen(
                                  bill: bill,
                                  santri: santri,
                                ),
                              ),
                            );
                          }
                        },
                        icon: Icon(
                          bill.isPendingVerification
                              ? Icons.schedule_rounded
                              : Icons.payment_rounded,
                          size: 16,
                        ),
                        label: Text(
                          bill.isPendingVerification
                              ? 'Status Verifikasi'
                              : 'Bayar Sekarang',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: bill.isPendingVerification
                              ? const Color(0xFFD97706)
                              : AppColors.secondaryContainer,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          textStyle: GoogleFonts.manrope(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }
}
