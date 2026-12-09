import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_transitions.dart';
import '../../state/app_state.dart';
import '../../widgets/app_top_bar.dart';
import '../../widgets/currency_helper.dart';
import '../../models/santri_model.dart';
import 'topup_status_screen.dart';

class PaketFasilitasModel {
  final String id;
  final String name;
  final int price;
  final String priceLabel;
  final String badge;
  final String desc;
  final IconData icon;
  final List<String> features;

  const PaketFasilitasModel({
    required this.id,
    required this.name,
    required this.price,
    required this.priceLabel,
    required this.badge,
    required this.desc,
    required this.icon,
    required this.features,
  });
}

class TopUpScreen extends StatefulWidget {
  const TopUpScreen({super.key});

  @override
  State<TopUpScreen> createState() => _TopUpScreenState();
}

class _TopUpScreenState extends State<TopUpScreen> {
  final appState = AppState();
  late int _selectedSantriIdx;
  String _allocation = 'saku'; // 'saku' or 'paket'
  int _selectedNominal = 100000;
  final TextEditingController _customNominalController =
      TextEditingController(text: '100000');
  String _selectedPaymentMethod = 'BSI'; // 'BSI', 'MANDIRI', 'BCA_VA', 'QRIS'
  bool _hasUploadedProof = false;
  String? _uploadedFileName;

  final List<int> _quickNominals = [50000, 100000, 200000, 500000];

  int _selectedPaketIdx = 0;

  final List<PaketFasilitasModel> _paketList = const [
    PaketFasilitasModel(
      id: 'laundry',
      name: 'Paket Laundry & Kebersihan Asrama',
      price: 150000,
      priceLabel: 'Rp 150.000 / bln',
      badge: 'Langganan Bulanan',
      desc:
          'Layanan cuci 15 kg/bulan, setrika rapi, serta paket sabun & kebersihan santri.',
      icon: Icons.local_laundry_service_outlined,
      features: [
        'Layanan cuci & setrika rapi kuota 15 kg/bulan',
        'Paket sabun mandi, deterjen & kebersihan asrama',
        'Jadwal jemput-antar pakaian ke kamar asrama rutin',
      ],
    ),
    PaketFasilitasModel(
      id: 'kitab',
      name: 'Paket Kitab & ATK Pesantren',
      price: 250000,
      priceLabel: 'Rp 250.000 / smt',
      badge: 'Sekali Bayar',
      desc:
          'Pengadaan kitab kuning kurikulum baru, buku tulis santri, dan perlengkapan kelas.',
      icon: Icons.menu_book_outlined,
      features: [
        'Paket lengkap kitab kuning matan & syarah kurikulum PPMU',
        'Buku tulis bergaris berlogo pesantren (10 buku)',
        'Paket alat tulis, pensil & perlengkapan belajar santri',
      ],
    ),
    PaketFasilitasModel(
      id: 'ekskul',
      name: 'Paket Ekstrakurikuler & Bahasa',
      price: 180000,
      priceLabel: 'Rp 180.000 / bln',
      badge: 'Langganan Bulanan',
      desc:
          'Pembinaan intensif Muhadhoroh Arab-Inggris, kaligrafi, dan kegiatan kepanduan.',
      icon: Icons.record_voice_over_outlined,
      features: [
        'Pembinaan intensif Muhadhoroh Arab & Inggris 3x seminggu',
        'Pelatihan seni kaligrafi khat riq\'ah & naskhi profesional',
        'Kegiatan kepanduan Pramuka Pesantren & kepemimpinan santri',
      ],
    ),
    PaketFasilitasModel(
      id: 'kesehatan',
      name: 'Paket Kesehatan & Suplemen Santri',
      price: 120000,
      priceLabel: 'Rp 120.000 / bln',
      badge: 'Langganan Bulanan',
      desc:
          'Pemeriksaan rutin poskestren, madu murni, suplemen vitamin herbal & obat-obatan harian.',
      icon: Icons.health_and_safety_outlined,
      features: [
        'Pemeriksaan kesehatan berkala tim medis Poskestren',
        'Jatah madu hutan murni & suplemen vitamin santri',
        'Akses obat-obatan harian & perawatan santri sakit 24 jam',
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedSantriIdx = appState.selectedSantriIndex;
  }

  @override
  void dispose() {
    _customNominalController.dispose();
    super.dispose();
  }

  void _onSelectAllocation(String id) {
    setState(() {
      _allocation = id;
      if (id == 'paket') {
        _selectedNominal = _paketList[_selectedPaketIdx].price;
        _customNominalController.text =
            _paketList[_selectedPaketIdx].price.toString();
      } else {
        _selectedNominal = 100000;
        _customNominalController.text = '100000';
      }
    });
  }

  void _onSelectPaket(int idx) {
    setState(() {
      _selectedPaketIdx = idx;
      _selectedNominal = _paketList[idx].price;
      _customNominalController.text = _paketList[idx].price.toString();
    });
  }

  void _onSelectQuickNominal(int amount) {
    setState(() {
      _selectedNominal = amount;
      _customNominalController.text = amount.toString();
    });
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
            const SizedBox(height: 12),
            Text(
              'Pilih file foto struk ATM, screenshot M-Banking BSI, atau resi pembayaran.',
              textAlign: TextAlign.center,
              style: GoogleFonts.manrope(
                fontSize: 12,
                color: const Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 20),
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
                  _uploadedFileName = 'struk_transfer_bsi_241024.jpg';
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
              subtitle: const Text('Foto fisik resi transfer'),
              onTap: () {
                Navigator.of(ctx).pop();
                setState(() {
                  _hasUploadedProof = true;
                  _uploadedFileName = 'foto_resi_atm_kasir.jpg';
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  void _handleSubmitTopUp() {
    final amount = _allocation == 'paket'
        ? _paketList[_selectedPaketIdx].price
        : (int.tryParse(_customNominalController.text) ?? _selectedNominal);

    if (amount < 10000) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nominal minimal top-up adalah Rp 10.000'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final santri = appState.santriList[_selectedSantriIdx];
    final selectedPaket = _paketList[_selectedPaketIdx];

    // Create transaction in AppState
    final trx = appState.addTopUpTransaction(
      amount: amount,
      santriId: santri.id,
      bankName: _selectedPaymentMethod == 'BSI'
          ? 'Bank Syariah Indonesia (BSI)'
          : (_selectedPaymentMethod == 'MANDIRI'
              ? 'Bank Mandiri Syariah'
              : (_selectedPaymentMethod == 'BCA_VA'
                  ? 'BCA Virtual Account'
                  : 'QRIS Instan')),
      bankAccount: '7123-4567-89',
      title: _allocation == 'paket'
          ? 'Top-Up ${selectedPaket.name}'
          : 'Top-Up Saldo KTS Smart Pay',
      category: _allocation == 'paket'
          ? 'Paket & Fasilitas Santri'
          : 'Top-Up Saldo KTS',
      note: _allocation == 'paket'
          ? 'Paket: ${selectedPaket.name} (${selectedPaket.badge})'
          : 'Top-up saldo jajan santri via $_selectedPaymentMethod',
      isSimulatedInstantSuccess: true, // Show verified success status
    );

    // Push to Status Screen
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => TopUpStatusScreen(
          transaction: trx,
          santri: santri,
          initialSuccessState: true,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedSantri = appState.santriList[_selectedSantriIdx];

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
            // Title Bar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Top-Up Saldo Santri',
                          style: GoogleFonts.newsreader(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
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
                            'KTS SMART PAY',
                            style: GoogleFonts.manrope(
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              color: AppColors.onSecondaryFixed,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Isi saldo jajan kantin & tabungan digital santri',
                      style: GoogleFonts.manrope(
                        fontSize: 11,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.history_rounded,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 1. Multi Santri Selector
            Text(
              'Pilih Santri Penerima',
              style: GoogleFonts.manrope(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: List.generate(appState.santriList.length, (idx) {
                final santri = appState.santriList[idx];
                final isSelected = idx == _selectedSantriIdx;

                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedSantriIdx = idx),
                    child: Container(
                      margin: EdgeInsets.only(right: idx == 0 ? 8 : 0),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primaryContainer
                            : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primaryContainer
                              : const Color(0xFFE2E8F0),
                          width: isSelected ? 2 : 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFFFBBF24)
                                    : const Color(0xFFCBD5E1),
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
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  santri.nickname,
                                  style: GoogleFonts.manrope(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: isSelected
                                        ? Colors.white
                                        : const Color(0xFF1E293B),
                                  ),
                                ),
                                Text(
                                  CurrencyHelper.format(santri.balance),
                                  style: GoogleFonts.manrope(
                                    fontSize: 10,
                                    color: isSelected
                                        ? const Color(0xFFFDE68A)
                                        : const Color(0xFF047857),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (isSelected)
                            const Icon(
                              Icons.check_circle_rounded,
                              size: 16,
                              color: Color(0xFFFBBF24),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 16),

            // 2. Tujuan Pos Saldo
            Text(
              'Tujuan Pos Saldo',
              style: GoogleFonts.manrope(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _buildAllocationOption(
                    id: 'saku',
                    title: 'Uang Saku',
                    desc: 'Kantin & Koperasi harian santri',
                    icon: Icons.payments_outlined,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildAllocationOption(
                    id: 'paket',
                    title: 'Paket & Fasilitas',
                    desc: 'Paket laundry/asrama bulanan',
                    icon: Icons.inventory_2_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 3. Nominal Top-Up or Paket & Fasilitas
            if (_allocation == 'saku') ...[
              _buildUangSakuSection(),
            ] else ...[
              _buildPaketFasilitasSection(),
            ],
            const SizedBox(height: 16),

            // 4. Metode Pembayaran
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
                  Text(
                    'Pilih Metode Pembayaran',
                    style: GoogleFonts.manrope(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 12),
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
                    subtitle: '12984 14440197133',
                  ),
                  const Divider(height: 14),
                  _buildPaymentRadio(
                    id: 'QRIS',
                    title: 'QRIS Instan (Semua Dompet Digital)',
                    subtitle: 'Gopay, OVO, ShopeePay, LinkAja, DANA',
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
                        _hasUploadedProof ? 'Terlampir' : 'Wajib Diunggah',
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
                            horizontal: 16, vertical: 20),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFFCBD5E1),
                            style: BorderStyle.solid,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.cloud_upload_outlined,
                                color: AppColors.primary, size: 24),
                            const SizedBox(width: 10),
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
                                _uploadedFileName ?? 'bukti_transfer.jpg',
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

            // Ringkasan Top-Up
            _buildRingkasanTopUp(selectedSantri),
            const SizedBox(height: 20),

            // Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _handleSubmitTopUp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 3,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _allocation == 'paket'
                          ? Icons.inventory_2_rounded
                          : Icons.check_circle_outline_rounded,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        _allocation == 'paket'
                            ? 'Lanjutkan Pembayaran Paket (${CurrencyHelper.format(_paketList[_selectedPaketIdx].price)})'
                            : 'Kirim Pengajuan Top-Up (${CurrencyHelper.format(_selectedNominal)})',
                        style: GoogleFonts.manrope(
                          fontSize: 13.5,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAllocationOption({
    required String id,
    required String title,
    required String desc,
    required IconData icon,
  }) {
    final isSelected = _allocation == id;

    return GestureDetector(
      onTap: () => _onSelectAllocation(id),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withValues(alpha: 0.08)
              : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.primary : const Color(0xFFE2E8F0),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon,
                    size: 20,
                    color: isSelected
                        ? AppColors.primary
                        : const Color(0xFF64748B)),
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : const Color(0xFF94A3B8),
                      width: 2,
                    ),
                  ),
                  child: isSelected
                      ? Center(
                          child: Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        )
                      : null,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: GoogleFonts.manrope(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isSelected ? AppColors.primary : const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              desc,
              style: GoogleFonts.manrope(
                fontSize: 9.5,
                color: const Color(0xFF64748B),
                height: 1.25,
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

    return InkWell(
      onTap: () => setState(() => _selectedPaymentMethod = id),
      child: Row(
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? AppColors.primary : const Color(0xFF94A3B8),
                width: 2,
              ),
            ),
            child: isSelected
                ? Center(
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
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
                            horizontal: 6, vertical: 1.5),
                        decoration: BoxDecoration(
                          color: const Color(0xFFECFDF5),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          badge,
                          style: GoogleFonts.manrope(
                            fontSize: 8.5,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF047857),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.manrope(
                    fontSize: 10,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUangSakuSection() {
    return Container(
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
                'Pilih Nominal Top-Up',
                style: GoogleFonts.manrope(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
              Text(
                'Min. Rp 10.000',
                style: GoogleFonts.manrope(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF64748B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Quick chips
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _quickNominals.map((amount) {
              final isSelected = _selectedNominal == amount;
              return GestureDetector(
                onTap: () => _onSelectQuickNominal(amount),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary
                        : const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : const Color(0xFFCBD5E1),
                    ),
                  ),
                  child: Text(
                    CurrencyHelper.format(amount),
                    style: GoogleFonts.manrope(
                      fontSize: 11.5,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.w600,
                      color: isSelected
                          ? Colors.white
                          : const Color(0xFF334155),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),

          // Custom text input
          Text(
            'Nominal Kustom (Rupiah)',
            style: GoogleFonts.manrope(
              fontSize: 11,
              color: const Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _customNominalController,
            keyboardType: TextInputType.number,
            style: GoogleFonts.manrope(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
            decoration: InputDecoration(
              prefixText: 'Rp ',
              prefixStyle: GoogleFonts.manrope(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
              hintText: '0',
            ),
            onChanged: (val) {
              final parsed = int.tryParse(val) ?? 0;
              setState(() {
                _selectedNominal = parsed;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPaketFasilitasSection() {
    final selectedPaket = _paketList[_selectedPaketIdx];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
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
                    'Pilihan Paket & Fasilitas',
                    style: GoogleFonts.manrope(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E293B),
                    ),
                  ),
                  Text(
                    'Tarif resmi & langganan pesantren PPMU',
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
                  color: const Color(0xFFECFDF5),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFA7F3D0)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.verified_rounded,
                        size: 13, color: Color(0xFF047857)),
                    const SizedBox(width: 4),
                    Text(
                      'Resmi PPMU',
                      style: GoogleFonts.manrope(
                        fontSize: 9.5,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF047857),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Paket Selection Cards
          Column(
            children: List.generate(_paketList.length, (idx) {
              final paket = _paketList[idx];
              final isSelected = idx == _selectedPaketIdx;

              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InkWell(
                  onTap: () => _onSelectPaket(idx),
                  borderRadius: BorderRadius.circular(12),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primaryContainer.withValues(alpha: 0.06)
                          : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : const Color(0xFFE2E8F0),
                        width: isSelected ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primary
                                : const Color(0xFFE2E8F0),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            paket.icon,
                            size: 18,
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF475569),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      paket.name,
                                      style: GoogleFonts.manrope(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: isSelected
                                            ? AppColors.primary
                                            : const Color(0xFF1E293B),
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 5, vertical: 1.5),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? AppColors.primaryFixed
                                          : const Color(0xFFE2E8F0),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      paket.badge,
                                      style: GoogleFonts.manrope(
                                        fontSize: 8.5,
                                        fontWeight: FontWeight.bold,
                                        color: isSelected
                                            ? AppColors.primary
                                            : const Color(0xFF64748B),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    paket.priceLabel,
                                    style: GoogleFonts.manrope(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: isSelected
                                          ? AppColors.primary
                                          : const Color(0xFF475569),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primary
                                  : const Color(0xFF94A3B8),
                              width: 2,
                            ),
                          ),
                          child: isSelected
                              ? Center(
                                  child: Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: AppColors.primary,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                )
                              : null,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 8),

          // Card Rincian Paket Terpilih (paketDetailBox)
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF0FDF4),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.25),
                width: 1.2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top badge & price
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.primaryFixed,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        selectedPaket.badge.toUpperCase(),
                        style: GoogleFonts.manrope(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    Text(
                      CurrencyHelper.format(selectedPaket.price),
                      style: GoogleFonts.manrope(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Divider(height: 1, color: Color(0xFFD1FAE5)),
                const SizedBox(height: 10),

                // Name and Description
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.verified_rounded,
                      size: 20,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            selectedPaket.name,
                            style: GoogleFonts.manrope(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            selectedPaket.desc,
                            style: GoogleFonts.manrope(
                              fontSize: 11,
                              color: const Color(0xFF334155),
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Features checklist
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFA7F3D0)),
                  ),
                  child: Column(
                    children: selectedPaket.features.map((feature) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.check_circle_rounded,
                              size: 15,
                              color: Color(0xFF047857),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                feature,
                                style: GoogleFonts.manrope(
                                  fontSize: 10.5,
                                  color: const Color(0xFF1E293B),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 8),

                // Official status footnote
                Row(
                  children: [
                    const Icon(
                      Icons.info_outline_rounded,
                      size: 13,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Status: Tarif & Alokasi Ditentukan oleh Biro Keuangan PPMU',
                      style: GoogleFonts.manrope(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w600,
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
    );
  }

  Widget _buildRingkasanTopUp(SantriModel santri) {
    final currentNominal = _allocation == 'paket'
        ? _paketList[_selectedPaketIdx].price
        : _selectedNominal;
    final selectedPaket = _paketList[_selectedPaketIdx];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ringkasan Top-Up',
            style: GoogleFonts.manrope(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 12),
          _buildSummaryRow(
            label: 'Penerima',
            value: '${santri.name} (${santri.grade})',
            isBold: true,
          ),
          const SizedBox(height: 8),
          _buildSummaryRow(
            label: 'Pos Saldo',
            value: _allocation == 'saku'
                ? 'Uang Saku Harian'
                : 'Paket & Fasilitas',
            valueColor: _allocation == 'saku'
                ? AppColors.primary
                : AppColors.secondary,
            isBold: true,
          ),
          if (_allocation == 'paket') ...[
            const SizedBox(height: 8),
            _buildSummaryRow(
              label: 'Paket Terpilih',
              value: selectedPaket.name,
              isBold: true,
            ),
          ],
          const SizedBox(height: 8),
          _buildSummaryRow(
            label: 'Nominal Top-Up',
            value: CurrencyHelper.format(currentNominal),
            isBold: true,
          ),
          const SizedBox(height: 8),
          _buildSummaryRow(
            label: 'Biaya Administrasi',
            value: 'Rp 0 (Gratis)',
            valueColor: const Color(0xFF047857),
            isBold: true,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(height: 1, color: Color(0xFFE2E8F0)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Pembayaran',
                style: GoogleFonts.manrope(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
              Text(
                CurrencyHelper.format(currentNominal),
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.verified_user_outlined,
                  size: 16,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Verifikasi manual oleh Biro Keuangan PPMU maksimal 1x24 jam kerja santri.',
                    style: GoogleFonts.manrope(
                      fontSize: 10.5,
                      color: const Color(0xFF64748B),
                      height: 1.3,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow({
    required String label,
    required String value,
    Color? valueColor,
    bool isBold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.manrope(
            fontSize: 11.5,
            color: const Color(0xFF64748B),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: GoogleFonts.manrope(
              fontSize: 11.5,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
              color: valueColor ?? const Color(0xFF1E293B),
            ),
          ),
        ),
      ],
    );
  }
}
