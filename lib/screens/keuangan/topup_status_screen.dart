import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../models/santri_model.dart';
import '../../models/transaction_model.dart';
import '../../widgets/app_top_bar.dart';
import '../../widgets/currency_helper.dart';

class TopUpStatusScreen extends StatefulWidget {
  final TransactionModel transaction;
  final SantriModel santri;
  final bool initialSuccessState;

  const TopUpStatusScreen({
    super.key,
    required this.transaction,
    required this.santri,
    this.initialSuccessState = true,
  });

  @override
  State<TopUpStatusScreen> createState() => _TopUpStatusScreenState();
}

class _TopUpStatusScreenState extends State<TopUpStatusScreen> {
  late bool _isSuccess;

  @override
  void initState() {
    super.initState();
    _isSuccess = widget.initialSuccessState;
  }

  void _copyReference() {
    Clipboard.setData(ClipboardData(text: widget.transaction.referenceNo));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Nomor referensi berhasil disalin ke clipboard.'),
        backgroundColor: AppColors.primary,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final santri = widget.santri;
    final trx = widget.transaction;

    return Scaffold(
      appBar: const AppTopBar(
        title: 'BMS',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sub Header Bar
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
                          'Status Top-Up',
                          style: GoogleFonts.newsreader(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        Text(
                          'ID: ${trx.referenceNo}',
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
                            'Menghubungi Pusat Bantuan Keuangan PPMU via WhatsApp...'),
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

            // Demo Simulation Toggle Switch (View 11 vs 12)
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
                    'Simulasi Tampilan Status:',
                    style: GoogleFonts.manrope(
                      fontSize: 11,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => setState(() => _isSuccess = true),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: _isSuccess
                                ? AppColors.primary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Berhasil (HTML 11)',
                            style: GoogleFonts.manrope(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: _isSuccess
                                  ? Colors.white
                                  : const Color(0xFF475569),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () => setState(() => _isSuccess = false),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: !_isSuccess
                                ? const Color(0xFFD97706)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Pending (HTML 12)',
                            style: GoogleFonts.manrope(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: !_isSuccess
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

            // Banner Notifikasi Sukses / Pending
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _isSuccess
                    ? AppColors.primaryContainer
                    : const Color(0xFF78350F),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: _isSuccess
                          ? AppColors.primaryFixed
                          : const Color(0xFFFDE68A),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _isSuccess
                          ? Icons.verified_rounded
                          : Icons.hourglass_top_rounded,
                      color: _isSuccess
                          ? AppColors.primary
                          : const Color(0xFF78350F),
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              _isSuccess
                                  ? 'Top-Up Berhasil & Saldo Masuk!'
                                  : 'Bukti Transfer Berhasil Terkirim!',
                              style: GoogleFonts.manrope(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Container(
                          margin: const EdgeInsets.only(top: 2, bottom: 4),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: _isSuccess
                                ? AppColors.primaryFixed
                                : const Color(0xFFFDE68A),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            _isSuccess
                                ? 'Terverifikasi & Sukses'
                                : 'Pending Verifikasi Kasir',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              color: _isSuccess
                                  ? AppColors.primary
                                  : const Color(0xFF78350F),
                            ),
                          ),
                        ),
                        Text(
                          _isSuccess
                              ? 'Alhamdulillah, pembayaran telah diverifikasi oleh Biro Keuangan PPMU Panyeppen. Saldo KTS Smart Pay telah bertambah otomatis.'
                              : 'Formulir bukti transfer Anda telah tersimpan di antrean verifikasi kasir PPMU. Biasanya memerlukan waktu 5-15 menit.',
                          style: GoogleFonts.manrope(
                            fontSize: 10.5,
                            color: Colors.white.withValues(alpha: 0.9),
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(Icons.schedule_rounded,
                                size: 12, color: Color(0xFFA7F3D0)),
                            const SizedBox(width: 4),
                            Text(
                              _isSuccess
                                  ? 'Diverifikasi: ${trx.date}'
                                  : 'Diajukan: ${trx.date}',
                              style: GoogleFonts.manrope(
                                fontSize: 9.5,
                                color: const Color(0xFFA7F3D0),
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
            const SizedBox(height: 16),

            // Snapshot Card: Santri & Saldo Update
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFF34D399),
                              ),
                            ),
                            child: ClipOval(
                              child: Image.network(
                                santri.photoUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (ctx, err, stack) =>
                                    Container(color: Colors.grey),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Santri Penerima',
                                style: GoogleFonts.manrope(
                                  fontSize: 9.5,
                                  color: const Color(0xFF64748B),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                santri.name,
                                style: GoogleFonts.manrope(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF1E293B),
                                ),
                              ),
                              Text(
                                'NIS: ${santri.nis} • ${santri.grade}',
                                style: GoogleFonts.manrope(
                                  fontSize: 10,
                                  color: const Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Uang Saku KTS',
                          style: GoogleFonts.manrope(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Saldo update 3 cols
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.primary.withValues(alpha: 0.15),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              'Saldo Sebelum',
                              style: GoogleFonts.manrope(
                                fontSize: 9.5,
                                color: const Color(0xFF64748B),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              CurrencyHelper.format(santri.balance - trx.amount),
                              style: GoogleFonts.manrope(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF475569),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: 1,
                          height: 28,
                          color: const Color(0xFFCBD5E1),
                        ),
                        Column(
                          children: [
                            Text(
                              'Top-Up Masuk',
                              style: GoogleFonts.manrope(
                                fontSize: 9.5,
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '+ ${CurrencyHelper.format(trx.amount)}',
                              style: GoogleFonts.manrope(
                                fontSize: 13,
                                fontWeight: FontWeight.w900,
                                color: const Color(0xFF047857),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: 1,
                          height: 28,
                          color: const Color(0xFFCBD5E1),
                        ),
                        Column(
                          children: [
                            Text(
                              _isSuccess ? 'Saldo Sekarang' : 'Estimasi Saldo',
                              style: GoogleFonts.manrope(
                                fontSize: 9.5,
                                color: const Color(0xFF64748B),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              CurrencyHelper.format(santri.balance),
                              style: GoogleFonts.manrope(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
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
            const SizedBox(height: 16),

            // Tracking Verifikasi (Interactive Stepper)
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
                      Text(
                        'Tracking Verifikasi',
                        style: GoogleFonts.manrope(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      const Icon(Icons.sync_rounded,
                          size: 16, color: AppColors.primary),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Step 1
                  _buildStepRow(
                    step: 1,
                    isDone: true,
                    title: 'Pengajuan & Bukti Terunggah',
                    time: trx.date,
                    desc:
                        'Formulir transfer dan resi struk M-Banking BSI telah diterima server Tamjid.',
                  ),
                  const SizedBox(height: 14),

                  // Step 2
                  _buildStepRow(
                    step: 2,
                    isDone: _isSuccess,
                    isCurrent: !_isSuccess,
                    title: 'Verifikasi Biro Keuangan Pesantren',
                    time: _isSuccess ? trx.date : 'Sedang Diproses...',
                    desc: _isSuccess
                        ? 'Pencocokan mutasi giro rekening BSI 7123-4567-89 valid & sah. Petugas: Ust. Ahmad Fauzi (Kasir PPMU).'
                        : 'Petugas kasir sedang mencocokkan mutasi rekening koran PPMU.',
                  ),
                  const SizedBox(height: 14),

                  // Step 3
                  _buildStepRow(
                    step: 3,
                    isDone: _isSuccess,
                    title: 'Saldo KTS Smart Pay Aktif',
                    time: _isSuccess
                        ? 'Otomatis terisi ke chip KTS'
                        : 'Menunggu verifikasi kasir',
                    desc:
                        'Saldo dapat langsung digunakan di Kantin Asrama & Koperasi PPMU Panyeppen.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Rincian Transaksi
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
                      Text(
                        'Rincian Transaksi',
                        style: GoogleFonts.manrope(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: _isSuccess
                              ? const Color(0xFFD1FAE5)
                              : const Color(0xFFFEF3C7),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _isSuccess ? 'Lunas / Berhasil' : 'Menunggu',
                          style: GoogleFonts.manrope(
                            fontSize: 9.5,
                            fontWeight: FontWeight.bold,
                            color: _isSuccess
                                ? const Color(0xFF047857)
                                : const Color(0xFFB45309),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Reference Copy Row
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('No. Referensi Transaksi',
                                style: GoogleFonts.manrope(
                                    fontSize: 9.5,
                                    color: const Color(0xFF64748B))),
                            Text(
                              trx.referenceNo,
                              style: GoogleFonts.robotoMono(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                        ElevatedButton.icon(
                          onPressed: _copyReference,
                          icon: const Icon(Icons.content_copy_rounded, size: 12),
                          label: const Text('Salin'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            textStyle: GoogleFonts.manrope(
                              fontSize: 10.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  _buildDetailRow('Tujuan Pos', trx.category),
                  _buildDetailRow('Metode Pembayaran', trx.bankName ?? 'Bank BSI'),
                  _buildDetailRow('Nominal Top-Up', CurrencyHelper.format(trx.amount)),
                  _buildDetailRow('Biaya Admin', 'Gratis (Rp 0)'),
                  const Divider(height: 16),
                  _buildDetailRow(
                    'Total Pembayaran',
                    CurrencyHelper.format(trx.amount),
                    isBold: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Actions: Kembali ke Beranda & Simpan Bukti
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Kembali ke BMS'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              'Menyimpan Bukti Transaksi ${trx.referenceNo} (PDF)...'),
                          backgroundColor: AppColors.primary,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Cetak Bukti'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepRow({
    required int step,
    required bool isDone,
    bool isCurrent = false,
    required String title,
    required String time,
    required String desc,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: isDone
                ? AppColors.primary
                : (isCurrent ? const Color(0xFFD97706) : const Color(0xFFE2E8F0)),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: isDone
              ? const Icon(Icons.check_rounded, color: Colors.white, size: 14)
              : Text(
                  '$step',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: isCurrent ? Colors.white : const Color(0xFF64748B),
                  ),
                ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.manrope(
                      fontSize: 11.5,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E293B),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                    decoration: BoxDecoration(
                      color: isDone
                          ? const Color(0xFFD1FAE5)
                          : const Color(0xFFFEF3C7),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      isDone ? 'Selesai' : (isCurrent ? 'Proses' : 'Menunggu'),
                      style: TextStyle(
                        fontSize: 8.5,
                        fontWeight: FontWeight.bold,
                        color: isDone
                            ? const Color(0xFF047857)
                            : const Color(0xFFB45309),
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                time,
                style: GoogleFonts.manrope(
                  fontSize: 10,
                  color: const Color(0xFF64748B),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                desc,
                style: GoogleFonts.manrope(
                  fontSize: 10,
                  color: const Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.manrope(
              fontSize: 11,
              color: const Color(0xFF64748B),
            ),
          ),
          Text(
            value,
            style: GoogleFonts.manrope(
              fontSize: 11.5,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
              color: isBold ? AppColors.primary : const Color(0xFF1E293B),
            ),
          ),
        ],
      ),
    );
  }
}
