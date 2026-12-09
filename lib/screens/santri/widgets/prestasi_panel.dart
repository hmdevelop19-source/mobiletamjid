import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_transitions.dart';
import '../../../models/santri_model.dart';

class AchievementItem {
  final String title;
  final String event;
  final String category; // 'tahfidz', 'akademik', 'lomba'
  final String level; // 'Pondok', 'Kabupaten', 'Se-Madura', 'Nasional'
  final String date;
  final String rank; // 'Juara 1', 'Juara 2', 'Khatam', 'Peringkat 1'
  final Color medalColor;
  final IconData icon;
  final String certificateNo;

  const AchievementItem({
    required this.title,
    required this.event,
    required this.category,
    required this.level,
    required this.date,
    required this.rank,
    required this.medalColor,
    required this.icon,
    required this.certificateNo,
  });
}

class PrestasiPanel extends StatefulWidget {
  final SantriModel santri;

  const PrestasiPanel({super.key, required this.santri});

  @override
  State<PrestasiPanel> createState() => _PrestasiPanelState();
}

class _PrestasiPanelState extends State<PrestasiPanel> {
  int _selectedFilterIdx = 0; // 0: Semua, 1: Tahfidz & Kitab, 2: Akademik, 3: Perlombaan

  List<AchievementItem> _getAchievements() {
    final isDaffa = widget.santri.nickname.toLowerCase().contains('daffa');

    if (isDaffa) {
      return const [
        AchievementItem(
          title: 'Juara 2 Musabaqah Qira’atil Kutub (MQK)',
          event: 'Pekan Imtihan & Khotmil Qur’an PPMU 1445 H',
          category: 'lomba',
          level: 'Tingkat Pondok',
          date: 'September 2024',
          rank: 'Juara 2',
          medalColor: Color(0xFF94A3B8), // Silver
          icon: Icons.military_tech_rounded,
          certificateNo: 'PPMU/MQK/XI/2024/042',
        ),
        AchievementItem(
          title: 'Khatam Juz 30 & Ujian Tahfidz Mutqin',
          event: 'Majelis Halaqah Tahfidz PPMU Panyeppen',
          category: 'tahfidz',
          level: 'Tingkat Pondok',
          date: 'Agustus 2024',
          rank: 'Syahadah Mutqin',
          medalColor: Color(0xFF10B981), // Emerald
          icon: Icons.verified_rounded,
          certificateNo: 'PPMU/THF/VIII/2024/118',
        ),
        AchievementItem(
          title: 'Peringkat 1 Kelas X MA Miftahul Ulum',
          event: 'Penilaian Akhir Semester Genap TA 2023/2024',
          category: 'akademik',
          level: 'Madrasah Aliyah',
          date: 'Juni 2024',
          rank: 'Peringkat 1',
          medalColor: Color(0xFFF59E0B), // Gold
          icon: Icons.emoji_events_rounded,
          certificateNo: 'MAMU/RAPOR/VI/2024/001',
        ),
        AchievementItem(
          title: 'Juara 1 Pidato Bahasa Arab (Muhadharah)',
          event: 'Dies Natalis Pondok Pesantren Miftahul Ulum',
          category: 'lomba',
          level: 'Se-Pesantren',
          date: 'Februari 2024',
          rank: 'Juara 1',
          medalColor: Color(0xFFF59E0B), // Gold
          icon: Icons.emoji_events_rounded,
          certificateNo: 'PPMU/MUH/II/2024/015',
        ),
        AchievementItem(
          title: 'Harapan 1 Olimpiade Matematika Madrasah',
          event: 'Kompetisi Sains Madrasah (KSM) Kemenag',
          category: 'akademik',
          level: 'Kabupaten Pamekasan',
          date: 'November 2023',
          rank: 'Harapan 1',
          medalColor: Color(0xFF3B82F6), // Blue
          icon: Icons.workspace_premium_rounded,
          certificateNo: 'KMN/KSM/XI/2023/089',
        ),
      ];
    } else {
      return const [
        AchievementItem(
          title: 'Juara 1 Lomba Hifdzil Qur’an 5 Juz',
          event: 'MHQ Antar Pesantren Putri Se-Madura 1446 H',
          category: 'tahfidz',
          level: 'Se-Madura',
          date: 'Oktober 2024',
          rank: 'Juara 1',
          medalColor: Color(0xFFF59E0B), // Gold
          icon: Icons.emoji_events_rounded,
          certificateNo: 'MHQ-PUTRI/X/2024/007',
        ),
        AchievementItem(
          title: 'Peringkat 1 Kelas VII-B MTs Miftahul Ulum',
          event: 'Penilaian Akhir Semester Genap TA 2023/2024',
          category: 'akademik',
          level: 'Madrasah Tsanawiyah',
          date: 'Juni 2024',
          rank: 'Peringkat 1',
          medalColor: Color(0xFFF59E0B), // Gold
          icon: Icons.emoji_events_rounded,
          certificateNo: 'MTS-PUTRI/VI/2024/001',
        ),
        AchievementItem(
          title: 'Juara 2 Cerdas Cermat Fiqih Wanita (Safinah)',
          event: 'Pekan Rajabiyah PPMU Putri',
          category: 'lomba',
          level: 'Tingkat Pondok',
          date: 'Januari 2024',
          rank: 'Juara 2',
          medalColor: Color(0xFF94A3B8), // Silver
          icon: Icons.military_tech_rounded,
          certificateNo: 'PPMU-P/FIQ/I/2024/023',
        ),
        AchievementItem(
          title: 'Santriwati Teladan Kebersihan & Disiplin Asrama',
          event: 'Biro Pengasuhan & Keamanan Santri Putri',
          category: 'lomba',
          level: 'Tingkat Asrama',
          date: 'Juli 2024',
          rank: 'Teladan',
          medalColor: Color(0xFF10B981), // Emerald
          icon: Icons.stars_rounded,
          certificateNo: 'PPMU-P/TLD/VII/2024/005',
        ),
      ];
    }
  }

  void _showCertificateDialog(AchievementItem item) {
    showDialog(
      context: context,
      useRootNavigator: true,
      barrierDismissible: true,
      animationStyle: AppTransitions.dialog,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Container(
          width: double.infinity,
          constraints: const BoxConstraints(maxWidth: 380),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.verified_rounded,
                          color: AppColors.primary, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Piagam Penghargaan Digital',
                        style: GoogleFonts.manrope(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, size: 20),
                    onPressed: () => Navigator.of(ctx).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Certificate Card Simulator
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFBEB),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFFDE68A), width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: item.medalColor, width: 2),
                      ),
                      child: Icon(item.icon, color: item.medalColor, size: 32),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'PIAGAM PENGHARGAAN',
                      style: GoogleFonts.newsreader(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                        color: const Color(0xFF92400E),
                      ),
                    ),
                    Text(
                      'Diberikan kepada:',
                      style: GoogleFonts.manrope(
                        fontSize: 11,
                        color: const Color(0xFF78350F),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.santri.name.toUpperCase(),
                      textAlign: TextAlign.center,
                      style: GoogleFonts.manrope(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFF0F172A),
                      ),
                    ),
                    Text(
                      'NIS: ${widget.santri.nis} • ${widget.santri.school}',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.manrope(
                        fontSize: 10.5,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Atas Raihan: ${item.rank}',
                        style: GoogleFonts.manrope(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFB45309),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.title,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.manrope(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                    Text(
                      item.event,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.manrope(
                        fontSize: 11,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Divider(color: Color(0xFFFDE68A)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'No: ${item.certificateNo}',
                          style: GoogleFonts.robotoMono(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF94A3B8),
                          ),
                        ),
                        Text(
                          item.date,
                          style: GoogleFonts.manrope(
                            fontSize: 9.5,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF065F46),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Mengunduh Piagam ${item.title}...'),
                        backgroundColor: AppColors.primary,
                      ),
                    );
                  },
                  icon: const Icon(Icons.download_rounded, size: 16),
                  label: const Text('Unduh Piagam Digital (PDF)'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    final allList = _getAchievements();
    final filteredList = allList.where((item) {
      if (_selectedFilterIdx == 0) return true;
      if (_selectedFilterIdx == 1) return item.category == 'tahfidz';
      if (_selectedFilterIdx == 2) return item.category == 'akademik';
      return item.category == 'lomba';
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 0. Pemberitahuan Tab Prestasi
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFBEB),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFFDE68A)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.workspace_premium_rounded,
                  size: 18, color: Color(0xFFD97706)),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pemberitahuan Penghargaan & Prestasi Santri',
                      style: GoogleFonts.manrope(
                        fontSize: 11.5,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF92400E),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Piagam dan sertifikat kejuaraan terverifikasi resmi oleh Biro Pendidikan PPMU Panyeppen.',
                      style: GoogleFonts.manrope(
                        fontSize: 10.5,
                        color: const Color(0xFFB45309),
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Section Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(Icons.emoji_events_rounded,
                    size: 18, color: AppColors.secondary),
                const SizedBox(width: 6),
                Text(
                  'Daftar Prestasi & Penghargaan',
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.secondaryFixed,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                '${allList.length} Prestasi',
                style: GoogleFonts.manrope(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.onSecondaryFixed,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Summary Highlight Banner
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF022B1F), Color(0xFF064E3B)],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFF34D399).withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFFBBF24).withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFFBBF24), width: 1.5),
                ),
                child: const Icon(Icons.military_tech_rounded,
                    color: Color(0xFFFBBF24), size: 26),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Santri Berprestasi & Teladan',
                      style: GoogleFonts.manrope(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Tercatat resmi dalam Sistem Informasi Prestasi Pondok Pesantren Miftahul Ulum.',
                      style: GoogleFonts.manrope(
                        fontSize: 10,
                        color: const Color(0xFFA7F3D0),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Filter Pills
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              _buildFilterChip('Semua (${allList.length})', 0),
              _buildFilterChip('Tahfidz & Kitab', 1),
              _buildFilterChip('Akademik', 2),
              _buildFilterChip('Perlombaan', 3),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // List of Achievements
        if (filteredList.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Text(
              'Belum ada prestasi pada kategori ini.',
              style: GoogleFonts.manrope(
                fontSize: 12,
                color: const Color(0xFF94A3B8),
              ),
            ),
          )
        else
          ...filteredList.map((item) => _buildAchievementCard(item)),
      ],
    );
  }

  Widget _buildFilterChip(String label, int idx) {
    final isCur = _selectedFilterIdx == idx;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilterIdx = idx),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isCur ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isCur ? AppColors.primary : const Color(0xFFE2E8F0),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.manrope(
            fontSize: 11,
            fontWeight: isCur ? FontWeight.bold : FontWeight.w600,
            color: isCur ? Colors.white : const Color(0xFF64748B),
          ),
        ),
      ),
    );
  }

  Widget _buildAchievementCard(AchievementItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Rank Badge + Level Pill
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: item.medalColor.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(item.icon, color: item.medalColor, size: 16),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2.5),
                    decoration: BoxDecoration(
                      color: item.medalColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      item.rank,
                      style: GoogleFonts.manrope(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: item.medalColor == const Color(0xFFF59E0B)
                            ? const Color(0xFFB45309)
                            : (item.medalColor == const Color(0xFF10B981)
                                ? const Color(0xFF047857)
                                : const Color(0xFF334155)),
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2.5),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  item.level,
                  style: GoogleFonts.manrope(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Title
          Text(
            item.title,
            style: GoogleFonts.manrope(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 2),

          // Event & Date
          Text(
            item.event,
            style: GoogleFonts.manrope(
              fontSize: 11,
              color: const Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 10),

          // Footer Row: Date & Button Lihat Sertifikat
          Container(
            padding: const EdgeInsets.only(top: 8),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: Color(0xFFF1F5F9)),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.calendar_today_rounded,
                        size: 12, color: Color(0xFF94A3B8)),
                    const SizedBox(width: 4),
                    Text(
                      item.date,
                      style: GoogleFonts.manrope(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
                Material(
                  color: AppColors.primaryFixed.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(6),
                  child: InkWell(
                    onTap: () => _showCertificateDialog(item),
                    borderRadius: BorderRadius.circular(6),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.visibility_outlined,
                              size: 13, color: AppColors.primary),
                          const SizedBox(width: 4),
                          Text(
                            'Lihat Piagam',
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
