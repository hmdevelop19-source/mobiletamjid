import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../state/app_state.dart';
import 'widgets/wali_header_card.dart';
import 'widgets/santri_quick_carousel.dart';
import 'widgets/services_grid.dart';
import 'widgets/announcements_carousel.dart';
import 'widgets/santri_detail_modal.dart';
import 'widgets/all_services_modal.dart';
import '../../theme/app_transitions.dart';
import '../keuangan/topup_screen.dart';

class BerandaTab extends StatefulWidget {
  const BerandaTab({super.key});

  @override
  State<BerandaTab> createState() => _BerandaTabState();
}

class _BerandaTabState extends State<BerandaTab> {
  final appState = AppState();

  @override
  void initState() {
    super.initState();
    appState.addListener(_onStateChange);
  }

  @override
  void dispose() {
    appState.removeListener(_onStateChange);
    super.dispose();
  }

  void _onStateChange() {
    if (mounted) setState(() {});
  }

  void _showPermitModal() {
    final santri = appState.selectedSantri;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      sheetAnimationStyle: AppTransitions.bottomSheet,
      builder: (ctx) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.assignment_outlined,
                        color: Color(0xFFB45309),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Pengajuan Izin Santri',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        Text(
                          'Santri: ${santri.name}',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Navigator.of(ctx).pop(),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Jenis Perizinan',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('Izin Sakit / Berobat'),
                  selected: true,
                  selectedColor: AppColors.primaryFixed,
                  onSelected: (_) {},
                ),
                ChoiceChip(
                  label: const Text('Izin Kepulangan'),
                  selected: false,
                  onSelected: (_) {},
                ),
                ChoiceChip(
                  label: const Text('Sambangan Mendesak'),
                  selected: false,
                  onSelected: (_) {},
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Tuliskan alasan perizinan & durasi waktu...',
                fillColor: AppColors.surfaceContainerLow,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(ctx).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          'Pengajuan izin untuk ${santri.name} berhasil terkirim ke Pengasuh/Wali Kamar.'),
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
                child: const Text('Kirim Pengajuan Izin'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFlyerDetail(dynamic flyer) {
    showDialog(
      context: context,
      animationStyle: AppTransitions.dialog,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          flyer.title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: flyer.badgeColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    flyer.badge,
                    style: TextStyle(
                      color: flyer.badgeTextColor,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  flyer.dateOrTime,
                  style: const TextStyle(
                      fontSize: 11, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              flyer.description,
              style: const TextStyle(fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.location_on_rounded,
                    size: 14, color: AppColors.primary),
                const SizedBox(width: 4),
                Text(
                  flyer.locationOrCode,
                  style: const TextStyle(
                      fontSize: 11, color: AppColors.primary),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Tutup'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Aksi ${flyer.actionLabel} diproses.'),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            child: Text(flyer.actionLabel),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(16, 12, 16, 115 + bottomInset),
      child: Column(
        children: [
          // 1. Wali Identity Hero Card
          WaliHeaderCard(wali: appState.wali),
          const SizedBox(height: 16),

          // 2. Santri Horizontal Quick Selector
          SantriQuickCarousel(
            santriList: appState.santriList,
            selectedIndex: appState.selectedSantriIndex,
            onSelect: (idx) => appState.selectSantri(idx),
            onTapCard: (idx) {
              appState.selectSantri(idx);
              SantriDetailModal.show(
                context,
                santri: appState.santriList[idx],
              );
            },
          ),
          const SizedBox(height: 14),

          // 2.5 Quick Alert for Pending Bill
          if (appState.selectedSantriBills
              .any((b) => b.isPendingVerification)) ...[
            GestureDetector(
              onTap: () => appState.setNavIndex(2),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFEF3C7), Color(0xFFFDE68A)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: const Color(0xFFF59E0B).withValues(alpha: 0.5),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFD97706).withValues(alpha: 0.08),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        color: Color(0xFFF59E0B),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.hourglass_top_rounded,
                        color: Colors.white,
                        size: 13,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '1 Tagihan santri sedang menunggu verifikasi kasir',
                        style: GoogleFonts.manrope(
                          fontSize: 11.5,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF78350F),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Cek Status',
                      style: GoogleFonts.manrope(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFB45309),
                      ),
                    ),
                    const SizedBox(width: 2),
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 10,
                      color: Color(0xFFB45309),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
          ] else
            const SizedBox(height: 2),

          // 3. Layanan Terpadu 4x2 Grid
          ServicesGrid(
            onOpenSantri: () {
              SantriDetailModal.show(
                context,
                santri: appState.selectedSantri,
              );
            },
            onOpenKeuangan: () => appState.setNavIndex(2),
            onOpenTagihan: () => appState.setNavIndex(2),
            onOpenPresensi: () => appState.setNavIndex(1),
            onOpenPerizinan: _showPermitModal,
            onOpenTopUp: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const TopUpScreen()),
              );
            },
            onOpenDisiplin: () => appState.setNavIndex(1),
            onOpenAllServices: () => AllServicesModal.show(context),
          ),
          const SizedBox(height: 20),

          // 4. Kabar Pesantren (Announcement Flyers)
          AnnouncementsCarousel(
            announcements: appState.announcements,
            onOpenDetail: _showFlyerDetail,
          ),
        ],
      ),
    );
  }
}
