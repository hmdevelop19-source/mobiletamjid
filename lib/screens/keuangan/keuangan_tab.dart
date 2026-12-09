import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../state/app_state.dart';
import '../../models/bill_model.dart';
import '../../models/transaction_model.dart';
import '../../widgets/currency_helper.dart';
import 'widgets/kts_pay_card.dart';
import 'widgets/uang_saku_panel.dart';
import 'widgets/tagihan_panel.dart';
import 'widgets/transaksi_panel.dart';
import '../../theme/app_transitions.dart';
import 'topup_screen.dart';
import 'tagihan_status_screen.dart';

class KeuanganTab extends StatefulWidget {
  const KeuanganTab({super.key});

  @override
  State<KeuanganTab> createState() => _KeuanganTabState();
}

class _KeuanganTabState extends State<KeuanganTab> {
  final appState = AppState();
  int _activeTab = 0; // 0: Uang Saku, 1: Tagihan, 2: Transaksi
  late final PageController _cardPageController;

  @override
  void initState() {
    super.initState();
    _cardPageController =
        PageController(initialPage: appState.selectedSantriIndex);
    appState.addListener(_onStateChange);
  }

  @override
  void dispose() {
    _cardPageController.dispose();
    appState.removeListener(_onStateChange);
    super.dispose();
  }

  void _onStateChange() {
    if (mounted) {
      if (_cardPageController.hasClients &&
          _cardPageController.page?.round() != appState.selectedSantriIndex) {
        _cardPageController.animateToPage(
          appState.selectedSantriIndex,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
      setState(() {});
    }
  }

  void _showSetLimitModal() {
    int tempLimit = appState.dailyLimit;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      sheetAnimationStyle: AppTransitions.bottomSheet,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Atur Limit Belanja Harian',
                    style: GoogleFonts.manrope(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF0F172A),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.of(ctx).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Batasi pengeluaran jajan kantin & koperasi santri agar lebih hemat dan teratur.',
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  color: const Color(0xFF64748B),
                ),
              ),
              const SizedBox(height: 16),

              // Selected nominal chip choices
              Wrap(
                spacing: 8,
                children: [15000, 20000, 25000, 35000, 50000].map((val) {
                  final isCur = tempLimit == val;
                  return ChoiceChip(
                    label: Text('Rp ${val ~/ 1000}rb / hari'),
                    selected: isCur,
                    selectedColor: AppColors.primaryFixed,
                    labelStyle: TextStyle(
                      fontWeight: isCur ? FontWeight.bold : FontWeight.normal,
                      color: isCur ? AppColors.primary : const Color(0xFF475569),
                    ),
                    onSelected: (selected) {
                      if (selected) {
                        setModalState(() => tempLimit = val);
                      }
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    appState.setDailyLimit(tempLimit);
                    Navigator.of(ctx).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Limit harian santri berhasil diubah menjadi Rp ${tempLimit ~/ 1000}.000/hari.'),
                        backgroundColor: AppColors.primary,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text('Simpan Limit Belanja'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openTagihanStatus(BillModel bill) {
    final santri = appState.selectedSantri;
    final trxList = appState.transactions
        .where((t) => t.referenceNo == bill.invoiceNumber)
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
            bankName: 'Transfer Bank Syariah Indonesia (BSI)',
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
  }

  @override
  Widget build(BuildContext context) {
    final santri = appState.selectedSantri;
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final pendingBills = appState.selectedSantriBills
        .where((b) => b.isPendingVerification)
        .toList();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(16, 12, 16, 115 + bottomInset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sub-header Santri Switcher Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.account_balance_wallet_rounded,
                        size: 18, color: AppColors.primary),
                    const SizedBox(width: 6),
                    Text(
                      'KTS Smart Pay & Saldo Santri',
                      style: GoogleFonts.manrope(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                // Switch child button
                InkWell(
                  onTap: () {
                    final nextIdx = (appState.selectedSantriIndex + 1) %
                        appState.santriList.length;
                    appState.selectSantri(nextIdx);
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Text(
                          'Santri: ${santri.nickname}',
                          style: GoogleFonts.manrope(
                            fontSize: 10.5,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.swap_horiz_rounded,
                            size: 14, color: AppColors.primary),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // 1. Mode Geser Hero KtsPayCard
          SizedBox(
            height: 252,
            child: PageView.builder(
              controller: _cardPageController,
              itemCount: appState.santriList.length,
              onPageChanged: (idx) => appState.selectSantri(idx),
              itemBuilder: (context, idx) {
                final curSantri = appState.santriList[idx];
                return KtsPayCard(
                  santri: curSantri,
                  isSaldoVisible: appState.isSaldoVisible,
                  onToggleSaldo: () => appState.toggleSaldoVisibility(),
                  onTopUp: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const TopUpScreen()),
                    );
                  },
                  onTagihan: () => setState(() => _activeTab = 1),
                  onTransaksi: () => setState(() => _activeTab = 2),
                  onLimit: _showSetLimitModal,
                );
              },
            ),
          ),
          const SizedBox(height: 8),

          // Pagination Dots & Swipe Hint
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.swipe_rounded,
                        size: 14, color: AppColors.primary),
                    const SizedBox(width: 4),
                    Text(
                      'Geser kartu santri',
                      style: GoogleFonts.manrope(
                        fontSize: 10.5,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: List.generate(appState.santriList.length, (i) {
                    final isCur = i == appState.selectedSantriIndex;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(horizontal: 2.5),
                      width: isCur ? 22 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: isCur
                            ? AppColors.primary
                            : const Color(0xFFCBD5E1),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    );
                  }),
                ),
                Text(
                  '${santri.name} (${santri.grade.split(' ')[0]})',
                  style: GoogleFonts.manrope(
                    fontSize: 10.5,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // 1.5 Pending Verification Interactive Alert Banner
          if (pendingBills.isNotEmpty) ...[
            Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFEF3C7), Color(0xFFFDE68A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFFF59E0B).withValues(alpha: 0.6),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFD97706).withValues(alpha: 0.12),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => _openTagihanStatus(pendingBills.first),
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF59E0B),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.hourglass_top_rounded,
                        color: Colors.white,
                        size: 20,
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
                                'Menunggu Verifikasi Kasir',
                                style: GoogleFonts.manrope(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF78350F),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFB45309),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  'Proses',
                                  style: GoogleFonts.manrope(
                                    fontSize: 8.5,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${pendingBills.first.title} (${CurrencyHelper.format(pendingBills.first.totalAmount)})',
                            style: GoogleFonts.manrope(
                              fontSize: 11,
                              color: const Color(0xFF92400E),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Tracking',
                            style: GoogleFonts.manrope(
                              fontSize: 10.5,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFFB45309),
                            ),
                          ),
                          const SizedBox(width: 2),
                          const Icon(
                            Icons.chevron_right_rounded,
                            size: 14,
                            color: Color(0xFFB45309),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
      ],

          // Segmented Tabs: Uang Saku vs Tagihan vs Arsip
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                _buildTabButton('Uang Saku', Icons.payments_outlined, 0),
                _buildTabButton(
                  'Tagihan SPP',
                  Icons.receipt_long_rounded,
                  1,
                  hasPending: pendingBills.isNotEmpty,
                ),
                _buildTabButton('Transaksi', Icons.receipt_rounded, 2),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Dynamic Panel
          if (_activeTab == 0)
            UangSakuPanel(
              dailyLimit: appState.dailyLimit,
              transactions: appState.selectedSantriExpenses,
              onSetLimit: _showSetLimitModal,
            )
          else if (_activeTab == 1)
            TagihanPanel(
              bills: appState.selectedSantriBills,
              santri: santri,
              onPayBill: (billId) => appState.payBill(billId),
              onResetDemo: () => appState.resetBillsForDemo(),
            )
          else
            TransaksiPanel(
              transactions: appState.selectedSantriOfficialTransactions,
              santri: santri,
            ),
        ],
      ),
    );
  }

  Widget _buildTabButton(String title, IconData icon, int index,
      {bool hasPending = false}) {
    final isCur = index == _activeTab;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _activeTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isCur ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            boxShadow: isCur
                ? [
                    BoxShadow(
                      color: const Color(0xFF064E3B).withValues(alpha: 0.25),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(
                    icon,
                    size: 15,
                    color: isCur ? Colors.white : const Color(0xFF64748B),
                  ),
                  if (hasPending)
                    Positioned(
                      top: -3,
                      right: -3,
                      child: Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                          color: Color(0xFFF59E0B),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 5),
              Text(
                title,
                style: GoogleFonts.manrope(
                  fontSize: 11,
                  fontWeight: isCur ? FontWeight.bold : FontWeight.w600,
                  color: isCur ? Colors.white : const Color(0xFF475569),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
