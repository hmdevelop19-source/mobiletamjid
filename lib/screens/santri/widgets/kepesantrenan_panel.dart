import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';
import '../../../models/santri_model.dart';
import '../../../models/presensi_log_model.dart';
import 'presensi_detail_modal.dart';

class KepesantrenanPanel extends StatefulWidget {
  final SantriModel santri;

  const KepesantrenanPanel({super.key, required this.santri});

  @override
  State<KepesantrenanPanel> createState() => _KepesantrenanPanelState();
}

class _KepesantrenanPanelState extends State<KepesantrenanPanel> {
  bool _isScheduleExpanded = false;

  final List<Map<String, dynamic>> _dailySchedule = [
    {
      'time': '03.30 - 04.30',
      'activity': 'Qiyamullail & Sholat Subuh Berjamaah',
      'location': 'Masjid Jami\' PPMU Panyeppen',
      'icon': Icons.mosque_rounded,
      'isHighlight': true,
    },
    {
      'time': '05.00 - 06.00',
      'activity': 'Pengajian Wetonan / Halaqah Sorogan Pagi',
      'location': 'Serambi Masjid & Halaqah Diniyah',
      'icon': Icons.auto_stories_rounded,
      'isHighlight': false,
    },
    {
      'time': '06.00 - 07.15',
      'activity': 'Ro\'an Kebersihan Asrama & Sarapan Pagi',
      'location': 'Lingkungan Asrama Santri',
      'icon': Icons.cleaning_services_rounded,
      'isHighlight': false,
    },
    {
      'time': '07.15 - 12.30',
      'activity': 'KBM Sekolah Formal (Madrasah)',
      'location': 'Gedung KBM MA / MTs PPMU',
      'icon': Icons.school_rounded,
      'isHighlight': true,
    },
    {
      'time': '12.30 - 13.30',
      'activity': 'Sholat Dzuhur Berjamaah & Istirahat Qailulah',
      'location': 'Masjid Jami\' & Kamar Santri',
      'icon': Icons.wb_sunny_rounded,
      'isHighlight': false,
    },
    {
      'time': '15.00 - 16.30',
      'activity': 'Sholat Ashar Berjamaah & Sorogan Kitab Sore',
      'location': 'Masjid & Majelis Diniyah',
      'icon': Icons.menu_book_rounded,
      'isHighlight': false,
    },
    {
      'time': '16.30 - 17.30',
      'activity': 'Kegiatan Ekstrakurikuler / Olahraga Santri',
      'location': 'Lapangan & Sanggar PPMU',
      'icon': Icons.sports_volleyball_rounded,
      'isHighlight': false,
    },
    {
      'time': '17.30 - 19.30',
      'activity': 'Sholat Maghrib, Rotibul Haddad & Sholat Isya',
      'location': 'Masjid Jami\' PPMU Panyeppen',
      'icon': Icons.nightlight_round,
      'isHighlight': true,
    },
    {
      'time': '19.30 - 21.30',
      'activity': 'Takror (Belajar Mandiri) & Muhafadzah Nadhom',
      'location': 'Kamar & Ruang Belajar Asrama',
      'icon': Icons.lightbulb_rounded,
      'isHighlight': false,
    },
    {
      'time': '21.30 - 22.00',
      'activity': 'Apel Presensi Malam Kamar & Doa Bersama',
      'location': 'Masing-masing Kamar Asrama',
      'icon': Icons.checklist_rounded,
      'isHighlight': true,
    },
    {
      'time': '22.00 - 03.30',
      'activity': 'Jam Malam & Wajib Istirahat Tidur',
      'location': 'Asrama Santri PPMU',
      'icon': Icons.bed_rounded,
      'isHighlight': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final santri = widget.santri;
    final isKubar = santri.pesantrenProgram.toUpperCase().contains('KUBAR');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 0. Pemberitahuan Tab Kepesantrenan
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFBFDBFE)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.campaign_rounded,
                  size: 18, color: Color(0xFF1D4ED8)),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pemberitahuan Kepesantrenan & Keasramaan PPMU',
                      style: GoogleFonts.manrope(
                        fontSize: 11.5,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E40AF),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Pemantauan program unggulan pesantren (${santri.pesantrenProgram}), penempatan asrama dan kamar, rutinitas harian santri, serta rekap presensi asrama dan ubudiyah.',
                      style: GoogleFonts.manrope(
                        fontSize: 10.5,
                        color: const Color(0xFF2563EB),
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

        // ==========================================
        // 1. PROGRAM PESANTREN (KUBAR / TIBYAN)
        // ==========================================
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(Icons.stars_rounded,
                    size: 18, color: AppColors.secondary),
                const SizedBox(width: 6),
                Text(
                  '1. Program Pesantren',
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
                color: isKubar
                    ? const Color(0xFFECFDF5)
                    : const Color(0xFFFFFBEB),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: isKubar
                      ? const Color(0xFFA7F3D0)
                      : const Color(0xFFFDE68A),
                ),
              ),
              child: Text(
                'Program ${santri.pesantrenProgram}',
                style: GoogleFonts.manrope(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: isKubar
                      ? const Color(0xFF047857)
                      : const Color(0xFFB45309),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Program Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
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
              // Program Banner Header
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isKubar
                      ? const Color(0xFFF0FDF4)
                      : const Color(0xFFFFFBEB),
                  borderRadius: BorderRadius.circular(12),
                  border: Border(
                    left: BorderSide(
                      color: isKubar
                          ? AppColors.primary
                          : const Color(0xFFD97706),
                      width: 4,
                    ),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            santri.pesantrenProgramTitle,
                            style: GoogleFonts.manrope(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: isKubar
                                  ? AppColors.primary
                                  : const Color(0xFF78350F),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: isKubar
                                ? const Color(0xFFD1FAE5)
                                : const Color(0xFFFEF3C7),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            santri.pesantrenProgramStatus,
                            style: GoogleFonts.manrope(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              color: isKubar
                                  ? const Color(0xFF047857)
                                  : const Color(0xFFB45309),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      santri.pesantrenProgramDesc,
                      style: GoogleFonts.manrope(
                        fontSize: 10.5,
                        color: const Color(0xFF64748B),
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Detail Info Row: Tingkat & Pembina Program
              Row(
                children: [
                  Expanded(
                    child: _buildInfoItem(
                      label: 'Jenjang / Tingkat',
                      value: santri.pesantrenProgramLevel,
                      icon: Icons.layers_rounded,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildInfoItem(
                      label: 'Pembina Program',
                      value: santri.pesantrenProgramPembina,
                      icon: Icons.person_outline_rounded,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Fokus Capaian Program
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_outline_rounded,
                      size: 15,
                      color: isKubar
                          ? AppColors.primary
                          : const Color(0xFFD97706),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isKubar
                                ? 'Fokus Capaian Program KUBAR:'
                                : 'Fokus Capaian Program TIBYAN:',
                            style: GoogleFonts.manrope(
                              fontSize: 10.5,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF334155),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isKubar
                                ? 'Pendalaman Qawa\'idul I\'rab, penguasaan makna gandul pegon kitab kuning gundul, dan sorogan mandiri kitab Fathul Qorib.'
                                : 'Bimbingan intensif tartil Tajwid Al-Qur\'an, kefasihan makharijul huruf, serta hafalan nadhom qawa\'id fiqih dasar.',
                            style: GoogleFonts.manrope(
                              fontSize: 10,
                              color: const Color(0xFF64748B),
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // ==========================================
        // 2. INFORMASI ASRAMA & KAMAR
        // ==========================================
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(Icons.hotel_rounded,
                    size: 18, color: AppColors.secondary),
                const SizedBox(width: 6),
                Text(
                  '2. Informasi Asrama & Kamar',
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
                color: AppColors.primaryFixed.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                'Mukim Aktif',
                style: GoogleFonts.manrope(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Asrama Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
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
              // Header Asrama
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(12),
                  border: const Border(
                    left: BorderSide(color: AppColors.primary, width: 4),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            santri.asramaName,
                            style: GoogleFonts.manrope(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            santri.asramaRoom,
                            style: GoogleFonts.manrope(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.night_shelter_rounded,
                          size: 20, color: AppColors.primary),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Musyrif & Ketua Kamar
              Row(
                children: [
                  Expanded(
                    child: _buildInfoItem(
                      label: 'Musyrif / Pembina Asrama',
                      value: santri.asramaMusyrif,
                      icon: Icons.shield_outlined,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildInfoItem(
                      label: 'Ro\'is Ghorfah (Ketua Kamar)',
                      value: santri.asramaRois,
                      icon: Icons.supervisor_account_rounded,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Kapasitas Kamar Info
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.people_alt_rounded,
                        size: 15, color: Color(0xFF64748B)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Kapasitas: 8 Santri/Kamar • Fasilitas: Kasur Tingkat, Lemari Pribadi & Meja Belajar',
                        style: GoogleFonts.manrope(
                          fontSize: 10,
                          color: const Color(0xFF475569),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // ==========================================
        // 3. JADWAL RUTINITAS KEGIATAN PESANTREN
        // ==========================================
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(Icons.schedule_rounded,
                    size: 18, color: AppColors.secondary),
                const SizedBox(width: 6),
                Text(
                  '3. Jadwal Rutinitas Pesantren',
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            InkWell(
              onTap: () =>
                  setState(() => _isScheduleExpanded = !_isScheduleExpanded),
              borderRadius: BorderRadius.circular(6),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                child: Row(
                  children: [
                    Text(
                      _isScheduleExpanded ? 'Tutup Jadwal' : 'Lihat Semua (11)',
                      style: GoogleFonts.manrope(
                        fontSize: 10.5,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    Icon(
                      _isScheduleExpanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      size: 16,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Schedule List Container
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            children: [
              ...(_isScheduleExpanded
                      ? _dailySchedule
                      : _dailySchedule.take(4))
                  .map((item) {
                final isHighlight = item['isHighlight'] as bool;
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isHighlight
                        ? const Color(0xFFF0FDF4)
                        : const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isHighlight
                          ? const Color(0xFFBBF7D0)
                          : const Color(0xFFE2E8F0),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: isHighlight
                              ? AppColors.primary.withValues(alpha: 0.12)
                              : const Color(0xFFE2E8F0),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          item['icon'] as IconData,
                          size: 15,
                          color: isHighlight
                              ? AppColors.primary
                              : const Color(0xFF64748B),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['activity'] as String,
                              style: GoogleFonts.manrope(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF1E293B),
                              ),
                            ),
                            Text(
                              item['location'] as String,
                              style: GoogleFonts.manrope(
                                fontSize: 9.5,
                                color: const Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        item['time'] as String,
                        style: GoogleFonts.robotoMono(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: isHighlight
                              ? AppColors.primary
                              : const Color(0xFF475569),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // ==========================================
        // 4. INFORMASI ABSENSI ASRAMA & UBUDIYAH
        // ==========================================
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(Icons.event_available_rounded,
                    size: 18, color: AppColors.secondary),
                const SizedBox(width: 6),
                Text(
                  '4. Presensi Asrama & Ubudiyah',
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            InkWell(
              onTap: () => PresensiDetailModal.show(
                context,
                santri: santri,
                initialCategory: PresensiCategory.asrama,
                title: 'Presensi Asrama & Ubudiyah',
              ),
              borderRadius: BorderRadius.circular(6),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                child: Text(
                  'Log Lengkap >',
                  style: GoogleFonts.manrope(
                    fontSize: 10.5,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // 4A. Kartu Presensi Asrama
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.hotel_rounded,
                          size: 16, color: AppColors.primary),
                      const SizedBox(width: 6),
                      Text(
                        'Presensi Keasramaan & Apel Malam',
                        style: GoogleFonts.manrope(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 7, vertical: 2.5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD1FAE5),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'Kehadiran ${santri.asramaAttendanceRate}',
                      style: GoogleFonts.manrope(
                        fontSize: 9.5,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF047857),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Attendance pills
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildAttendancePill('Hadir', '${santri.asramaHadir}',
                      const Color(0xFF047857), const Color(0xFFECFDF5)),
                  _buildAttendancePill('Izin', '${santri.asramaIzin}',
                      const Color(0xFFD97706), const Color(0xFFFFFBEB)),
                  _buildAttendancePill('Sakit', '${santri.asramaSakit}',
                      const Color(0xFF0284C7), const Color(0xFFF0F9FF)),
                  _buildAttendancePill('Alpa', '${santri.asramaAlpa}',
                      const Color(0xFFE11D48), const Color(0xFFFFF1F2)),
                ],
              ),
              const SizedBox(height: 12),

              // Button Detail Absen Asrama
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => PresensiDetailModal.show(
                    context,
                    santri: santri,
                    initialCategory: PresensiCategory.asrama,
                    title: 'Detail Presensi Asrama PPMU',
                  ),
                  icon: const Icon(Icons.calendar_month_outlined, size: 14),
                  label: Text(
                    'Lihat Detail Hari & Tanggal Absen Asrama',
                    style: GoogleFonts.manrope(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // 4B. Kartu Presensi Ubudiyah
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.mosque_rounded,
                          size: 16, color: Color(0xFFD97706)),
                      const SizedBox(width: 6),
                      Text(
                        'Presensi Ubudiyah & Sholat Berjamaah',
                        style: GoogleFonts.manrope(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 7, vertical: 2.5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF3C7),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'Kehadiran ${santri.ubudiyahAttendanceRate}',
                      style: GoogleFonts.manrope(
                        fontSize: 9.5,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFB45309),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Attendance pills
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildAttendancePill('Hadir', '${santri.ubudiyahHadir}',
                      const Color(0xFF047857), const Color(0xFFECFDF5)),
                  _buildAttendancePill('Izin', '${santri.ubudiyahIzin}',
                      const Color(0xFFD97706), const Color(0xFFFFFBEB)),
                  _buildAttendancePill('Sakit', '${santri.ubudiyahSakit}',
                      const Color(0xFF0284C7), const Color(0xFFF0F9FF)),
                  _buildAttendancePill('Alpa', '${santri.ubudiyahAlpa}',
                      const Color(0xFFE11D48), const Color(0xFFFFF1F2)),
                ],
              ),
              const SizedBox(height: 12),

              // Button Detail Absen Ubudiyah
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => PresensiDetailModal.show(
                    context,
                    santri: santri,
                    initialCategory: PresensiCategory.ubudiyah,
                    title: 'Detail Presensi Ubudiyah & Sholat 5 Waktu',
                  ),
                  icon: const Icon(Icons.calendar_month_outlined, size: 14),
                  label: Text(
                    'Lihat Detail Hari & Tanggal Absen Ubudiyah',
                    style: GoogleFonts.manrope(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFB45309),
                    side: const BorderSide(color: Color(0xFFD97706)),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoItem({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 13, color: const Color(0xFF64748B)),
              const SizedBox(width: 4),
              Text(
                label,
                style: GoogleFonts.manrope(
                  fontSize: 9.5,
                  color: const Color(0xFF64748B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.manrope(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttendancePill(
      String label, String count, Color color, Color bgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            count,
            style: GoogleFonts.manrope(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.manrope(
              fontSize: 9.5,
              color: color.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}
