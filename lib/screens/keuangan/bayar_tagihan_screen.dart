import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_transitions.dart';
import '../../models/santri_model.dart';
import '../../models/bill_model.dart';
import '../../state/app_state.dart';
import '../../widgets/app_top_bar.dart';
import '../../widgets/currency_helper.dart';
import 'tagihan_status_screen.dart';

class BayarTagihanScreen extends StatefulWidget {
  final BillModel bill;
  final SantriModel santri;

  const BayarTagihanScreen({
    super.key,
    required this.bill,
    required this.santri,
  });

  @override
  State<BayarTagihanScreen> createState() => _BayarTagihanScreenState();
}

class _BayarTagihanScreenState extends State<BayarTagihanScreen> {
  final appState = AppState();
  String _selectedPaymentMethod = 'BSI'; // 'BSI', 'MANDIRI', 'BCA_VA', 'QRIS'
  bool _hasUploadedProof = false;
  String? _uploadedFileName;

  void _copyAccountNumber(String number) {
    Clipboard.setData(ClipboardData(text: number));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Nomor rekening / VA berhasil disalin ke clipboard.'),
        backgroundColor: AppColors.primary,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _simulateUploadFile() {
    showModalBottomSheet(
      context: context,
      sheetAnimationStyle: AppTransitions.bottomSheet,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Unggah Bukti Transfer',
              style: GoogleFonts.manrope(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Pilih file foto struk ATM, screenshot M-Banking BSI, atau resi pembayaran tagihan.',
              textAlign: TextAlign.center,
              style: GoogleFonts.manrope(
                fontSize: 12,
                color: const Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 18),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Color(0xFFECFDF5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.photo_library_rounded,
                    color: AppColors.primary),
              ),
              title: const Text('Galeri Foto / Tangkapan Layar'),
              subtitle: const Text('JPG, PNG (Maks 5MB)'),
              onTap: () {
                Navigator.of(ctx).pop();
                setState(() {
                  _hasUploadedProof = true;
                  _uploadedFileName = 'struk_spp_${widget.bill.period.replaceAll(' ', '_').toLowerCase()}.jpg';
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('File struk transfer berhasil dilampirkan.'),
                    backgroundColor: AppColors.primary,
                  ),
                );
              },
            ),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Color(0xFFEEF2FF),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.camera_alt_rounded,
                    color: Color(0xFF4338CA)),
              ),
              title: const Text('Buka Kamera Langsung'),
              subtitle: const Text('Foto fisik resi transfer ATM/Teller'),
              onTap: () {
                Navigator.of(ctx).pop();
                setState(() {
                  _hasUploadedProof = true;
                  _uploadedFileName = 'foto_resi_atm_spp.jpg';
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  void _handleConfirmPayment() {
    String bankName = 'Bank Syariah Indonesia (BSI)';
    String bankAccount = '7123-4567-89';

    if (_selectedPaymentMethod == 'MANDIRI') {
      bankName = 'Bank Mandiri Syariah';
      bankAccount = '144-00-9821-4321';
    } else if (_selectedPaymentMethod == 'BCA_VA') {
      bankName = 'BCA Virtual Account';
      bankAccount = '12984 ${widget.santri.nis}';
    } else if (_selectedPaymentMethod == 'QRIS') {
      bankName = 'QRIS Instan PPMU';
      bankAccount = 'ID-QRIS-PPMU-2025';
    }

    final trx = appState.submitBillPaymentPending(
      billId: widget.bill.id,
      bankName: bankName,
      bankAccount: bankAccount,
    );

    if (trx != null) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => TagihanStatusScreen(
            transaction: trx,
            bill: widget.bill.copyWith(
              isPaid: false,
              isPendingVerification: true,
            ),
            santri: widget.santri,
            initialPendingState: true,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final bill = widget.bill;
    final santri = widget.santri;

    String currentAccountNum = '7123-4567-89';
    String currentAccountHolder = 'Biro Keuangan PP. Miftahul Ulum';
    if (_selectedPaymentMethod == 'MANDIRI') {
      currentAccountNum = '144-00-9821-4321';
      currentAccountHolder = 'Pondok Pesantren Miftahul Ulum Panyeppen';
    } else if (_selectedPaymentMethod == 'BCA_VA') {
      currentAccountNum = '12984 ${santri.nis}';
      currentAccountHolder = 'PPMU - ${santri.name}';
    } else if (_selectedPaymentMethod == 'QRIS') {
      currentAccountNum = 'NMID: ID1020039842881';
      currentAccountHolder = 'QRIS PPMU PANYEPPEN (Semua E-Wallet)';
    }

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
            // Title Bar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              'Bayar Tagihan Santri',
                              style: GoogleFonts.newsreader(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.secondaryFixed,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'SPP & SYAHRIAH',
                              style: GoogleFonts.manrope(
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                color: AppColors.onSecondaryFixed,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Selesaikan iuran bulanan & SPP santri secara resmi',
                        style: GoogleFonts.manrope(
                          fontSize: 11,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.receipt_long_rounded,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 1. Santri Recipient Card
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primary, width: 1.5),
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
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          santri.name,
                          style: GoogleFonts.manrope(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF0F172A),
                          ),
                        ),
                        Text(
                          '${santri.grade} • NIS: ${santri.nis}',
                          style: GoogleFonts.manrope(
                            fontSize: 10.5,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // 2. Bill Invoice Summary Box
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: const Color(0xFFFE932C).withValues(alpha: 0.4),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                          border: Border.all(color: const Color(0xFFFDE68A)),
                        ),
                        child: Text(
                          'Jatuh Tempo: ${bill.dueDate}',
                          style: GoogleFonts.manrope(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFFB45309),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Breakdown table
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
                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Tagihan SPP',
                        style: GoogleFonts.manrope(
                          fontSize: 11,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                      Text(
                        CurrencyHelper.format(bill.totalAmount),
                        style: GoogleFonts.manrope(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 3. Payment Method Selection
            Text(
              'Pilih Metode Pembayaran',
              style: GoogleFonts.manrope(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 8),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  _buildPaymentRadio(
                    id: 'BSI',
                    title: 'Transfer Bank Syariah Indonesia (BSI)',
                    subtitle: '7123-4567-89 a.n. Biro Keuangan PPMU',
                    badge: 'Rekomendasi',
                  ),
                  const Divider(height: 14),
                  _buildPaymentRadio(
                    id: 'MANDIRI',
                    title: 'Bank Mandiri Syariah',
                    subtitle: '144-00-9821-4321 a.n. PPMU Panyeppen',
                  ),
                  const Divider(height: 14),
                  _buildPaymentRadio(
                    id: 'BCA_VA',
                    title: 'BCA Virtual Account',
                    subtitle: '12984 ${santri.nis}',
                  ),
                  const Divider(height: 14),
                  _buildPaymentRadio(
                    id: 'QRIS',
                    title: 'QRIS Instan PPMU (Semua Dompet Digital)',
                    subtitle: 'Gopay, OVO, ShopeePay, DANA, LinkAja',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // 4. Rekening Detail Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFBBF7D0)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _selectedPaymentMethod == 'QRIS'
                            ? 'Kode Pembayaran QRIS'
                            : (_selectedPaymentMethod == 'BCA_VA'
                                ? 'Nomor Virtual Account'
                                : 'Nomor Rekening Tujuan'),
                        style: GoogleFonts.manrope(
                          fontSize: 11,
                          color: const Color(0xFF166534),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _copyAccountNumber(currentAccountNum),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFF86EFAC)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.copy_rounded,
                                  size: 11, color: Color(0xFF166534)),
                              const SizedBox(width: 4),
                              Text(
                                'Salin',
                                style: GoogleFonts.manrope(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF166534),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    currentAccountNum,
                    style: GoogleFonts.robotoMono(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF14532D),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'a.n. $currentAccountHolder',
                    style: GoogleFonts.manrope(
                      fontSize: 11,
                      color: const Color(0xFF166534),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 5. Upload Bukti Transfer Box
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
                        'Lampirkan Bukti Transfer',
                        style: GoogleFonts.manrope(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                      Text(
                        _hasUploadedProof ? 'Terlampir' : 'Opsional / Disarankan',
                        style: GoogleFonts.manrope(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: _hasUploadedProof
                              ? const Color(0xFF047857)
                              : AppColors.secondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  if (!_hasUploadedProof)
                    GestureDetector(
                      onTap: _simulateUploadFile,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFFCBD5E1),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.cloud_upload_outlined,
                                color: AppColors.primary, size: 22),
                            const SizedBox(width: 8),
                            Text(
                              'Pilih Struk atau Tangkapan Layar',
                              style: GoogleFonts.manrope(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFECFDF5),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFA7F3D0)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.check_circle_rounded,
                                  color: Color(0xFF047857), size: 20),
                              const SizedBox(width: 8),
                              Text(
                                _uploadedFileName ?? 'struk_spp.jpg',
                                style: GoogleFonts.manrope(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF047857),
                                ),
                              ),
                            ],
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline_rounded,
                                color: Color(0xFFE11D48), size: 18),
                            onPressed: () {
                              setState(() {
                                _hasUploadedProof = false;
                                _uploadedFileName = null;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 6. Ringkasan Pembayaran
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
                      Text(
                        'Total Iuran Tagihan',
                        style: GoogleFonts.manrope(
                          fontSize: 11.5,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                      Text(
                        CurrencyHelper.format(bill.totalAmount),
                        style: GoogleFonts.manrope(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Biaya Admin & Layanan',
                        style: GoogleFonts.manrope(
                          fontSize: 11.5,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                      Text(
                        'Rp 0 (Gratis)',
                        style: GoogleFonts.manrope(
                          fontSize: 11.5,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF047857),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Pembayaran',
                        style: GoogleFonts.manrope(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF0F172A),
                        ),
                      ),
                      Text(
                        CurrencyHelper.format(bill.totalAmount),
                        style: GoogleFonts.manrope(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            // Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _handleConfirmPayment,
                icon: const Icon(Icons.check_circle_outline_rounded, size: 20),
                label: Text(
                    'Konfirmasi & Bayar Tagihan (${CurrencyHelper.format(bill.totalAmount)})'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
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
        ),
      ),
    );
  }

  Widget _buildPaymentRadio({
    required String id,
    required String title,
    required String subtitle,
    String? badge,
  }) {
    final isSelected = _selectedPaymentMethod == id;

    return GestureDetector(
      onTap: () => setState(() => _selectedPaymentMethod = id),
      child: Container(
        color: Colors.transparent,
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.primary : const Color(0xFFCBD5E1),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                        ),
                      ),
                    )
                  : null,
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
                          title,
                          style: GoogleFonts.manrope(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF1E293B),
                          ),
                        ),
                      ),
                      if (badge != null) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.primaryFixed,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            badge,
                            style: GoogleFonts.manrope(
                              fontSize: 8.5,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.manrope(
                      fontSize: 10.5,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
