import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_transitions.dart';
import '../../state/app_state.dart';
import '../../widgets/ornaments/islamic_ornament.dart';

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final String time;
  final String category; // 'keuangan', 'akademik', 'pesantren'
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;
  final String? actionLabel;
  final int? targetNavIndex;
  bool isRead;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.category,
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
    this.actionLabel,
    this.targetNavIndex,
    this.isRead = false,
  });
}

class NotifikasiScreen extends StatefulWidget {
  const NotifikasiScreen({super.key});

  @override
  State<NotifikasiScreen> createState() => _NotifikasiScreenState();
}

class _NotifikasiScreenState extends State<NotifikasiScreen> {
  int _activeFilter = 0; // 0: Semua, 1: Keuangan, 2: Akademik, 3: Pesantren

  final List<NotificationItem> _notifications = [
    NotificationItem(
      id: 'notif_1',
      title: 'Top-Up Saldo KTS Smart Pay Berhasil',
      message:
          'Top-up saldo BMS Daffa Ibnu Hafiz sebesar Rp 100.000 via VA BCA telah berhasil diverifikasi dan saldo telah masuk ke kartu KTS.',
      time: '10 menit yang lalu',
      category: 'keuangan',
      icon: Icons.add_card_rounded,
      iconColor: const Color(0xFF047857),
      iconBgColor: const Color(0xFFECFDF5),
      actionLabel: 'Cek Saldo BMS',
      targetNavIndex: 2,
      isRead: false,
    ),
    NotificationItem(
      id: 'notif_2',
      title: 'Tagihan SPP & Syahriah November 2024',
      message:
          'Tagihan Infaq Syahriah Pondok & Diniyah bulan November 2024 untuk Daffa Ibnu Hafiz sebesar Rp 600.000 telah diterbitkan.',
      time: '1 jam yang lalu',
      category: 'keuangan',
      icon: Icons.receipt_long_rounded,
      iconColor: const Color(0xFFE11D48),
      iconBgColor: const Color(0xFFFFF1F2),
      actionLabel: 'Bayar Tagihan',
      targetNavIndex: 2,
      isRead: false,
    ),
    NotificationItem(
      id: 'notif_3',
      title: 'Presensi Sholat Shubuh & KBM Pagi',
      message:
          'Alhamdulillah, santri Daffa Ibnu Hafiz tercatat HADIR pada Sholat Shubuh berjamaah di Masjid Jami\' & KBM Pagi Kelas 2-A MA.',
      time: 'Pagi ini, 05:15 WIB',
      category: 'akademik',
      icon: Icons.event_available_rounded,
      iconColor: const Color(0xFF0D9488),
      iconBgColor: const Color(0xFFF0FDFA),
      actionLabel: 'Lihat Presensi',
      targetNavIndex: 1,
      isRead: false,
    ),
    NotificationItem(
      id: 'notif_4',
      title: 'Setoran Tahfidz Al-Qur\'an Juz 15',
      message:
          'Santri Daffa telah menyelesaikan setoran hafalan Surah Al-Kahfi ayat 1-30 dengan predikat Mutqin di hadapan Ustadz Pembimbing.',
      time: 'Kemarin, 16:30 WIB',
      category: 'akademik',
      icon: Icons.menu_book_rounded,
      iconColor: const Color(0xFFD97706),
      iconBgColor: const Color(0xFFFFFBEB),
      actionLabel: 'Catatan Tahfidz',
      targetNavIndex: 1,
      isRead: true,
    ),
    NotificationItem(
      id: 'notif_5',
      title: 'Agenda Sambangan & Kunjungan Wali Santri',
      message:
          'Diberitahukan kepada seluruh wali santri, agenda sambangan santri bulan ini dijadwalkan pada hari Ahad, 10 November 2024 pukul 08:00 - 16:00 WIB.',
      time: '2 hari yang lalu',
      category: 'pesantren',
      icon: Icons.campaign_rounded,
      iconColor: const Color(0xFF059669),
      iconBgColor: const Color(0xFFECFDF5),
      actionLabel: 'Maklumat Pondok',
      targetNavIndex: null,
      isRead: true,
    ),
    NotificationItem(
      id: 'notif_6',
      title: 'Maklumat Pengasuh PPMU Panyeppen',
      message:
          'Himbauan menjaga kedisiplinan dan doa bersama keluarga santri dalam menyongsong Imtihan Akhirussanah PPMU Panyeppen 1445 H.',
      time: '4 hari yang lalu',
      category: 'pesantren',
      icon: Icons.description_rounded,
      iconColor: const Color(0xFF4338CA),
      iconBgColor: const Color(0xFFEEF2FF),
      actionLabel: 'Baca Maklumat',
      targetNavIndex: null,
      isRead: true,
    ),
  ];

  int get _unreadCount => _notifications.where((n) => !n.isRead).length;

  List<NotificationItem> get _filteredNotifications {
    if (_activeFilter == 1) {
      return _notifications.where((n) => n.category == 'keuangan').toList();
    } else if (_activeFilter == 2) {
      return _notifications.where((n) => n.category == 'akademik').toList();
    } else if (_activeFilter == 3) {
      return _notifications.where((n) => n.category == 'pesantren').toList();
    }
    return _notifications;
  }

  void _markAllAsRead() {
    setState(() {
      for (final n in _notifications) {
        n.isRead = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Semua notifikasi telah ditandai dibaca.'),
        backgroundColor: AppColors.primary,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.primary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFFDE68A),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 1.5),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(2),
              child: Image.network(
                AppColors.logoUrl,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.school_rounded,
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Notifikasi',
                  style: GoogleFonts.manrope(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF0F172A),
                  ),
                ),
                Text(
                  'Pemberitahuan Sistem SIMTREN',
                  style: GoogleFonts.manrope(
                    fontSize: 10.5,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          if (_unreadCount > 0)
            TextButton.icon(
              onPressed: _markAllAsRead,
              icon: const Icon(Icons.done_all_rounded, size: 16, color: AppColors.primary),
              label: Text(
                'Tandai Dibaca',
                style: GoogleFonts.manrope(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: const Color(0xFFE2E8F0),
            height: 1,
          ),
        ),
      ),
      body: Stack(
        children: [
          // Islamic Background Watermark
          const Positioned.fill(
            child: IslamicWatermarkBackground(
              color: AppColors.primary,
              opacity: 0.045,
              scale: 2.3,
            ),
          ),
          Column(
            children: [
              // Filter Tabs Bar
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip(0, 'Semua (${_notifications.length})'),
                      const SizedBox(width: 8),
                      _buildFilterChip(1, 'BMS & Keuangan'),
                      const SizedBox(width: 8),
                      _buildFilterChip(2, 'Akademik'),
                      const SizedBox(width: 8),
                      _buildFilterChip(3, 'Pesantren'),
                    ],
                  ),
                ),
              ),
              const Divider(height: 1, thickness: 1, color: Color(0xFFE2E8F0)),

              // List of Notifications
              Expanded(
                child: _filteredNotifications.isEmpty
                    ? _buildEmptyState()
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
                        itemCount: _filteredNotifications.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final item = _filteredNotifications[index];
                          return _buildNotificationCard(item);
                        },
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(int index, String label) {
    final isSelected = _activeFilter == index;
    return GestureDetector(
      onTap: () => setState(() => _activeFilter = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : const Color(0xFFE2E8F0),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.manrope(
            fontSize: 11.5,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
            color: isSelected ? Colors.white : const Color(0xFF475569),
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationCard(NotificationItem item) {
    return GestureDetector(
      onTap: () {
        setState(() => item.isRead = true);
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: item.isRead ? Colors.white : const Color(0xFFF0FDF4),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: item.isRead
                ? const Color(0xFFE2E8F0).withValues(alpha: 0.8)
                : const Color(0xFFA7F3D0),
            width: item.isRead ? 0.9 : 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: item.isRead ? 0.02 : 0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row: Icon + Title + Time + Unread indicator
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: item.iconBgColor,
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(
                      color: item.iconColor.withValues(alpha: 0.2),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Icon(item.icon, color: item.iconColor, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              item.title,
                              style: GoogleFonts.manrope(
                                fontSize: 12.5,
                                fontWeight: item.isRead
                                    ? FontWeight.w700
                                    : FontWeight.w800,
                                color: const Color(0xFF0F172A),
                              ),
                            ),
                          ),
                          if (!item.isRead) ...[
                            const SizedBox(width: 6),
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Color(0xFFEF4444),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time_rounded,
                            size: 11,
                            color: const Color(0xFF94A3B8),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            item.time,
                            style: GoogleFonts.manrope(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF94A3B8),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Message text
            Padding(
              padding: const EdgeInsets.only(left: 48),
              child: Text(
                item.message,
                style: GoogleFonts.manrope(
                  fontSize: 11.5,
                  height: 1.45,
                  color: const Color(0xFF334155),
                ),
              ),
            ),

            // Action Button
            if (item.actionLabel != null) ...[
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 48),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () {
                        setState(() => item.isRead = true);
                        if (item.targetNavIndex != null) {
                          Navigator.of(context).pop();
                          AppState().setNavIndex(item.targetNavIndex!);
                        } else {
                          showDialog(
                            context: context,
                            animationStyle: AppTransitions.dialog,
                            builder: (ctx) => AlertDialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              title: Text(
                                item.title,
                                style: GoogleFonts.manrope(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              content: Text(
                                item.message,
                                style: GoogleFonts.manrope(fontSize: 12.5),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.of(ctx).pop(),
                                  child: const Text('Tutup'),
                                ),
                              ],
                            ),
                          );
                        }
                      },
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: const Color(0xFFCBD5E1),
                            width: 0.8,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              item.actionLabel!,
                              style: GoogleFonts.manrope(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.arrow_forward_rounded,
                              size: 13,
                              color: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_off_outlined,
                color: Color(0xFF94A3B8),
                size: 32,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Tidak Ada Pemberitahuan',
              style: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Belum ada informasi baru untuk kategori yang dipilih.',
              textAlign: TextAlign.center,
              style: GoogleFonts.manrope(
                fontSize: 11.5,
                color: const Color(0xFF64748B),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
