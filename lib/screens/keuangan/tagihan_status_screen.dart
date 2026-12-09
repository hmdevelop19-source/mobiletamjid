import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../models/santri_model.dart';
import '../../models/bill_model.dart';
import '../../models/transaction_model.dart';
import '../../state/app_state.dart';
import '../../widgets/app_top_bar.dart';
import '../../widgets/currency_helper.dart';

class TagihanStatusScreen extends StatefulWidget {
  final TransactionModel transaction;
  final BillModel bill;
  final SantriModel santri;
  final bool initialPendingState;

  const TagihanStatusScreen({
    super.key,
    required this.transaction,
    required this.bill,
    required this.santri,
    this.initialPendingState = true,
  });

  @override
  State<TagihanStatusScreen> createState() => _TagihanStatusScreenState();
}

class _TagihanStatusScreenState extends State<TagihanStatusScreen> {
  final appState = AppState();
  late bool _isVerified;

  @override
  void initState() {
    super.initState();
    _isVerified = !widget.initialPendingState;
  }

  void _copyInvoice(BuildContext context) {
    Clipboard.setData(ClipboardData(text: widget.bill.invoiceNumber));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Nomor invoice berhasil disalin ke clipboard.'),
        backgroundColor: AppColors.primary,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _handleSimulateVerifyNow() {
    appState.verifyBillPayment(widget.bill.id);
    setState(() {
      _isVerified = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
            'Alhamdulillah! Bukti pembayaran berhasil diverifikasi oleh Kasir PPMU.'),
        backgroundColor: Color(0xFF047857),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final bill = widget.bill;
    final santri = widget.santri;
    final trx = widget.transaction;

    return Scaffold(
      appBar: const AppTopBar(
        title: 'BMS',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(16, 12, 16, 32 + bottomInset),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sub Header Navigation
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_rounded,
                          color: AppColors.primary),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _isVerified
                              ? 'Bukti Pembayaran Lunas'
                              : 'Menunggu Verifikasi',
                          style: GoogleFonts.newsreader(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        Text(
                          'ID: ${bill.invoiceNumber}',
                          style: GoogleFonts.robotoMono(
                            fontSize: 10,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                            'Menghubungi Kasir Keuangan PPMU via WhatsApp...'),
                        backgroundColor: AppColors.primary,
                      ),
                    );
                  },
                  icon: const Icon(Icons.support_agent_rounded, size: 16),
                  label: const Text('Bantuan'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.surfaceContainer,
                    foregroundColor: AppColors.primary,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    textStyle: GoogleFonts.manrope(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Demo Simulation Toggle Switch (Pending vs Lunas)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Simulasi Tampilan:',
                    style: GoogleFonts.manrope(
                      fontSize: 11,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (_isVerified) {
                            setState(() => _isVerified = false);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: !_isVerified
                                ? const Color(0xFFD97706)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Menunggu Verifikasi',
                            style: GoogleFonts.manrope(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: !_isVerified
                                  ? Colors.white
                                  : const Color(0xFF475569),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () {
                          if (!_isVerified) {
                            _handleSimulateVerifyNow();
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: _isVerified
                                ? AppColors.primary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Lunas Resmi',
                            style: GoogleFonts.manrope(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: _isVerified
                                  ? Colors.white
                                  : const Color(0xFF475569),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // 1. Hero Status Card (Pending vs Lunas)
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: _isVerified
                      ? const [
                          Color(0xFF022B1F),
                          Color(0xFF044332),
                          Color(0xFF064E3B),
                        ]
                      : const [
                          Color(0xFF78350F),
                          Color(0xFF92400E),
                          Color(0xFFB45309),
                        ],
                ),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: (_isVerified
                            ? const Color(0xFF064E3B)
                            : const Color(0xFFB45309))
                        .withValues(alpha: 0.25),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: (_isVerified
                              ? const Color(0xFF34D399)
                              : const Color(0xFFFDE68A))
                          .withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _isVerified
                            ? const Color(0xFF34D399)
                            : const Color(0xFFFDE68A),
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      _isVerified
                          ? Icons.check_circle_rounded
                          : Icons.hourglass_top_rounded,
                      color: _isVerified
                          ? const Color(0xFF34D399)
                          : const Color(0xFFFDE68A),
                      size: 34,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: (_isVerified
                              ? const Color(0xFF34D399)
                              : const Color(0xFFFDE68A))
                          .withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _isVerified
                              ? Icons.verified_rounded
                              : Icons.schedule_rounded,
                          size: 13,
                          color: _isVerified
                              ? const Color(0xFFA7F3D0)
                              : const Color(0xFFFEF3C7),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _isVerified
                              ? 'LUNAS & TERVERIFIKASI RESMI'
                              : 'MENUNGGU VERIFIKASI KASIR',
                          style: GoogleFonts.manrope(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                            color: _isVerified
                                ? const Color(0xFFA7F3D0)
                                : const Color(0xFFFEF3C7),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    CurrencyHelper.format(bill.totalAmount),
                    style: GoogleFonts.manrope(
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _isVerified
                        ? 'Pembayaran ${bill.title}'
                        : 'Bukti transfer terkirim • Estimasi verifikasi 5-15 menit',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.manrope(
                      fontSize: 11.5,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 2. Santri Identity Card
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.primary,
                        width: 1.5,
                      ),
                    ),
                    child: ClipOval(
                      child: Image.network(
                        santri.photoUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (ctx, err, stack) =>
                            Container(color: AppColors.primaryContainer),
                      ),
                    ),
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
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF0F172A),
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              _isVerified
                                  ? Icons.verified_rounded
                                  : Icons.info_outline_rounded,
                              size: 14,
                              color: _isVerified
                                  ? const Color(0xFF10B981)
                                  : const Color(0xFFD97706),
                            ),
                          ],
                        ),
                        Text(
                          '${santri.grade} • NIS: ${santri.nis}',
                          style: GoogleFonts.manrope(
                            fontSize: 11,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 3. Tracking Verifikasi Stepper
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.timeline_rounded,
                              size: 16, color: AppColors.primary),
                          const SizedBox(width: 6),
                          Text(
                            'Tracking Verifikasi Pembayaran',
                            style: GoogleFonts.manrope(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: _isVerified
                              ? const Color(0xFFECFDF5)
                              : const Color(0xFFFEF3C7),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          _isVerified ? 'Selesai' : 'Sedang Berjalan',
                          style: GoogleFonts.manrope(
                            fontSize: 9.5,
                            fontWeight: FontWeight.bold,
                            color: _isVerified
                                ? const Color(0xFF047857)
                                : const Color(0xFFB45309),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Step 1
                  _buildStepItem(
                    stepNumber: 1,
                    isDone: true,
                    isCurrent: false,
                    title: 'Pengajuan & Bukti Terunggah',
                    timestamp: trx.date,
                    desc:
                        'Formulir transfer dan resi struk pembayaran tagihan telah berhasil dikirim ke server Tamjid.',
                  ),
                  const SizedBox(height: 14),

                  // Step 2
                  _buildStepItem(
                    stepNumber: 2,
                    isDone: _isVerified,
                    isCurrent: !_isVerified,
                    title: 'Verifikasi Biro Keuangan Pesantren',
                    timestamp: _isVerified
                        ? trx.date
                        : 'Sedang diverifikasi kasir...',
                    desc: _isVerified
                        ? 'Pencocokan mutasi giro bank sah & valid. Petugas: Ust. Ahmad Fauzi (Kasir PPMU).'
                        : 'Petugas kasir sedang mencocokkan mutasi rekening bank pesantren.',
                  ),
                  const SizedBox(height: 14),

                  // Step 3
                  _buildStepItem(
                    stepNumber: 3,
                    isDone: _isVerified,
                    isCurrent: false,
                    title: 'Status Lunas & Terbit Kuitansi Resmi',
                    timestamp: _isVerified
                        ? 'Lunas & Tersedia'
                        : 'Menunggu antrean kasir',
                    desc: _isVerified
                        ? 'Tagihan SPP resmi lunas dan kuitansi PDF bertanda tangan digital telah terbit.'
                        : 'Kuitansi resmi PDF otomatis dapat diunduh begitu diverifikasi.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 4. Detail Transaksi Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFE2E8F0)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Rincian Transaksi',
                        style: GoogleFonts.manrope(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _copyInvoice(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.copy_rounded,
                                  size: 11, color: AppColors.primary),
                              const SizedBox(width: 4),
                              Text(
                                'Salin Ref',
                                style: GoogleFonts.manrope(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  _buildDetailRow('Nomor Invoice', bill.invoiceNumber),
                  _buildDetailRow('Waktu Pengajuan', trx.date),
                  _buildDetailRow(
                      'Metode Pembayaran', trx.bankName ?? 'Transfer Bank / VA'),
                  _buildDetailRow(
                      'Akun Rekening', trx.bankAccount ?? '7123-4567-89'),
                  _buildDetailRow(
                    'Status Verifikasi',
                    _isVerified
                        ? 'Sah & Terkonfirmasi Lunas'
                        : 'Menunggu Verifikasi Kasir',
                    valueColor: _isVerified
                        ? const Color(0xFF047857)
                        : const Color(0xFFB45309),
                  ),
                  _buildDetailRow(
                    'Verifikator',
                    _isVerified
                        ? (trx.verifierName ?? 'Ust. Ahmad Fauzi (Kasir PPMU)')
                        : 'Antrean Biro Keuangan PPMU',
                  ),
                  const Divider(height: 20),

                  // Pos Breakdown
                  Text(
                    'Pos Tagihan yang Dibayar:',
                    style: GoogleFonts.manrope(
                      fontSize: 11.5,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF475569),
                    ),
                  ),
                  const SizedBox(height: 8),

                  ...bill.items.map((it) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3.5),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              it.title,
                              style: GoogleFonts.manrope(
                                fontSize: 11.5,
                                color: const Color(0xFF334155),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            CurrencyHelper.format(it.amount),
                            style: GoogleFonts.manrope(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF0F172A),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Biaya Admin & Layanan',
                          style: GoogleFonts.manrope(
                            fontSize: 11.5,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Gratis (Rp 0)',
                        style: GoogleFonts.manrope(
                          fontSize: 11.5,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF047857),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _isVerified ? 'Total Lunas' : 'Total Tagihan',
                        style: GoogleFonts.manrope(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF0F172A),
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
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Action Buttons
            if (!_isVerified) ...[
              // Primary button: Instant verify simulation for demo
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _handleSimulateVerifyNow,
                  icon: const Icon(Icons.verified_rounded, size: 18),
                  label: const Text('Verifikasi Sekarang (Simulasi Kasir)'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: GoogleFonts.manrope(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                            'Menghubungi CS Keuangan Pesantren via WhatsApp...'),
                        backgroundColor: AppColors.primary,
                      ),
                    );
                  },
                  icon: const Icon(Icons.chat_rounded, size: 16),
                  label: const Text('Hubungi Kasir via WhatsApp'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF047857),
                    side: const BorderSide(color: Color(0xFF047857)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: GoogleFonts.manrope(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ] else ...[
              // Verified buttons
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Mengunduh Kuitansi Bukti Pembayaran ${bill.invoiceNumber} (PDF)...'),
                        backgroundColor: AppColors.primary,
                      ),
                    );
                  },
                  icon: const Icon(Icons.download_rounded, size: 18),
                  label: const Text('Unduh Kuitansi PDF'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: GoogleFonts.manrope(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF64748B),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  textStyle: GoogleFonts.manrope(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                child: const Text('Kembali ke Menu Keuangan'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepItem({
    required int stepNumber,
    required bool isDone,
    required bool isCurrent,
    required String title,
    required String timestamp,
    required String desc,
  }) {
    Color iconBg;
    Color iconColor;
    IconData icon;

    if (isDone) {
      iconBg = const Color(0xFFECFDF5);
      iconColor = const Color(0xFF047857);
      icon = Icons.check_rounded;
    } else if (isCurrent) {
      iconBg = const Color(0xFFFEF3C7);
      iconColor = const Color(0xFFB45309);
      icon = Icons.hourglass_top_rounded;
    } else {
      iconBg = const Color(0xFFF1F5F9);
      iconColor = const Color(0xFF94A3B8);
      icon = Icons.circle_outlined;
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: iconBg,
                shape: BoxShape.circle,
                border: Border.all(color: iconColor, width: 1.5),
              ),
              child: Icon(icon, color: iconColor, size: 14),
            ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: GoogleFonts.manrope(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                  ),
                  Text(
                    timestamp,
                    style: GoogleFonts.manrope(
                      fontSize: 9.5,
                      color: isCurrent
                          ? const Color(0xFFB45309)
                          : const Color(0xFF64748B),
                      fontWeight:
                          isCurrent ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                desc,
                style: GoogleFonts.manrope(
                  fontSize: 10.5,
                  color: const Color(0xFF64748B),
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 125,
            child: Text(
              label,
              style: GoogleFonts.manrope(
                fontSize: 11,
                color: const Color(0xFF64748B),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: GoogleFonts.manrope(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: valueColor ?? const Color(0xFF1E293B),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
