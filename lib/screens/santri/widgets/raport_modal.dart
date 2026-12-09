import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';
import '../../../models/santri_model.dart';
import '../../../widgets/ornaments/islamic_ornament.dart';
import '../../../models/presensi_log_model.dart';
import 'presensi_detail_modal.dart';

enum RaportType { formal, diniyah }

class RaportModal extends StatelessWidget {
  final SantriModel santri;
  final RaportType type;

  const RaportModal({
    super.key,
    required this.santri,
    required this.type,
  });

  static void show(
    BuildContext context, {
    required SantriModel santri,
    required RaportType type,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => RaportModal(santri: santri, type: type),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isFormal = type == RaportType.formal;
    final isDaffa = santri.id == 'daffa';

    final institution = isFormal
        ? santri.school
        : 'Madrasah Diniyah Takmiliyah PP. Miftahul Ulum Panyeppen';
    final className = isFormal ? santri.grade : santri.diniyahClass;
    final teacherName = isFormal ? santri.teacher : santri.diniyahTeacher;
    final avgScore = isFormal ? santri.lastReportScore : santri.diniyahScore;
    final rank = isFormal ? santri.lastReportRank : santri.diniyahRank;
    final totalStudents = isFormal ? 34 : 28;
    final attendanceRate =
        isFormal ? santri.formalAttendanceRate : santri.diniyahAttendanceRate;
    final hadir = isFormal ? santri.formalHadir : santri.diniyahHadir;
    final izin = isFormal ? santri.formalIzin : santri.diniyahIzin;
    final sakit = isFormal ? santri.formalSakit : santri.diniyahSakit;
    final alpa = isFormal ? santri.formalAlpa : santri.diniyahAlpa;

    final subjects = isFormal
        ? _getFormalSubjects(isDaffa)
        : _getDiniyahSubjects(isDaffa);

    return Container(
      height: MediaQuery.of(context).size.height * 0.90,
      decoration: const BoxDecoration(
        color: Color(0xFFF8FAFC),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Drag handle
          Container(
            margin: const EdgeInsets.only(top: 10, bottom: 8),
            width: 42,
            height: 4.5,
            decoration: BoxDecoration(
              color: const Color(0xFFCBD5E1),
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          // Header Banner
          Container(
            margin: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: isFormal
                  ? AppColors.heroCardGradient
                  : const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF451A03),
                        Color(0xFF78350F),
                        Color(0xFF9A3412),
                      ],
                    ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: (isFormal
                          ? const Color(0xFF064E3B)
                          : const Color(0xFF78350F))
                      .withValues(alpha: 0.25),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: IslamicWatermarkBackground(
                    color: isFormal
                        ? const Color(0xFFFDE68A)
                        : const Color(0xFFFED7AA),
                    opacity: 0.12,
                    scale: 2.3,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  isFormal
                                      ? 'RAPOR DIGITAL FORMAL • SEMESTER GANJIL'
                                      : 'RAPOR MADRASAH DINIYAH • 1445/1446 H',
                                  style: GoogleFonts.manrope(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.8,
                                    color: const Color(0xFFFDE68A),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                institution,
                                style: GoogleFonts.manrope(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'TA 2024/2025 • PPMU Panyeppen',
                                style: GoogleFonts.manrope(
                                  fontSize: 10.5,
                                  color: const Color(0xFFA7F3D0),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(Icons.close_rounded,
                              color: Colors.white, size: 22),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Divider(color: Colors.white24, height: 1),
                    const SizedBox(height: 10),

                    // Student & Homeroom Teacher info
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Nama Santri',
                                style: GoogleFonts.manrope(
                                  fontSize: 9.5,
                                  color: Colors.white70,
                                ),
                              ),
                              Text(
                                santri.name,
                                style: GoogleFonts.manrope(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'NIS: ${santri.nis} • NISN: ${santri.nisn}',
                                style: GoogleFonts.robotoMono(
                                  fontSize: 10,
                                  color: const Color(0xFFFDE68A),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 38,
                          color: Colors.white24,
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isFormal ? 'Wali Kelas' : 'Ustadz Pembimbing',
                                style: GoogleFonts.manrope(
                                  fontSize: 9.5,
                                  color: Colors.white70,
                                ),
                              ),
                              Text(
                                teacherName,
                                style: GoogleFonts.manrope(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                className,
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
                  ],
                ),
              ],
            ),
          ),

          // Scrollable Body
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // KPI Score Summary Cards
                  Row(
                    children: [
                      Expanded(
                        child: _buildMetricCard(
                          label: 'Rata-rata Nilai',
                          value: avgScore.toStringAsFixed(1),
                          subtitle: 'Skala 100',
                          icon: Icons.grade_rounded,
                          color: const Color(0xFF047857),
                          bgColor: const Color(0xFFECFDF5),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildMetricCard(
                          label: 'Peringkat Kelas',
                          value: 'Ke-$rank',
                          subtitle: 'Dari $totalStudents Santri',
                          icon: Icons.emoji_events_rounded,
                          color: const Color(0xFFD97706),
                          bgColor: const Color(0xFFFFFBEB),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildMetricCard(
                          label: 'Kehadiran',
                          value: attendanceRate,
                          subtitle: '$hadir Pertemuan',
                          icon: Icons.fact_check_rounded,
                          color: const Color(0xFF0284C7),
                          bgColor: const Color(0xFFF0F9FF),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Rekap Absensi Detail Card
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.calendar_month_rounded,
                                size: 15, color: AppColors.primary),
                            const SizedBox(width: 6),
                            Text(
                              isFormal
                                  ? 'Rekapitulasi Presensi KBM Formal'
                                  : 'Rekapitulasi Presensi Halaqah Diniyah',
                              style: GoogleFonts.manrope(
                                fontSize: 11.5,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF1E293B),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildAbsenceTag(
                                'Hadir', '$hadir', const Color(0xFF047857), const Color(0xFFECFDF5)),
                            _buildAbsenceTag(
                                'Izin', '$izin', const Color(0xFFD97706), const Color(0xFFFFFBEB)),
                            _buildAbsenceTag(
                                'Sakit', '$sakit', const Color(0xFF0284C7), const Color(0xFFF0F9FF)),
                            _buildAbsenceTag(
                                'Alpa', '$alpa', const Color(0xFFE11D48), const Color(0xFFFFF1F2)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        InkWell(
                          onTap: () => PresensiDetailModal.show(
                            context,
                            santri: santri,
                            initialCategory: isFormal
                                ? PresensiCategory.formal
                                : PresensiCategory.diniyah,
                            title: isFormal
                                ? 'Detail Presensi KBM Formal'
                                : 'Detail Presensi Halaqah Diniyah',
                          ),
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: const Color(0xFFCBD5E1)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.calendar_month_outlined,
                                    size: 13,
                                    color: isFormal
                                        ? AppColors.primary
                                        : const Color(0xFFB45309)),
                                const SizedBox(width: 6),
                                Text(
                                  'Lihat Log Tanggal & Hari Presensi',
                                  style: GoogleFonts.manrope(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.bold,
                                    color: isFormal
                                        ? AppColors.primary
                                        : const Color(0xFFB45309),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Section Title: Daftar Nilai Mata Pelajaran / Kitab
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isFormal
                            ? 'Rincian Nilai Mata Pelajaran'
                            : 'Rincian Evaluasi Kitab Kuning',
                        style: GoogleFonts.manrope(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE2E8F0),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '${subjects.length} Materi',
                          style: GoogleFonts.manrope(
                            fontSize: 9.5,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF475569),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Table of Subjects
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Column(
                      children: [
                        // Table Header
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                          decoration: const BoxDecoration(
                            color: Color(0xFFF8FAFC),
                            borderRadius:
                                BorderRadius.vertical(top: Radius.circular(14)),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 4,
                                child: Text(
                                  isFormal ? 'Mata Pelajaran' : 'Kitab / Fan Ilmu',
                                  style: GoogleFonts.manrope(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF64748B),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  'KKM',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.manrope(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF64748B),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  'Nilai',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.manrope(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF64748B),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  'Predikat',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.manrope(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF64748B),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(height: 1, color: Color(0xFFE2E8F0)),

                        // Table Rows
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: subjects.length,
                          separatorBuilder: (ctx, idx) =>
                              const Divider(height: 1, color: Color(0xFFF1F5F9)),
                          itemBuilder: (ctx, idx) {
                            final s = subjects[idx];
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 10),
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 4,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          s['name'] as String,
                                          style: GoogleFonts.manrope(
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                            color: const Color(0xFF1E293B),
                                          ),
                                        ),
                                        if (s['category'] != null)
                                          Text(
                                            s['category'] as String,
                                            style: GoogleFonts.manrope(
                                              fontSize: 9.5,
                                              color: const Color(0xFF94A3B8),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Text(
                                      '${s['kkm']}',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.manrope(
                                        fontSize: 11,
                                        color: const Color(0xFF64748B),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Text(
                                      '${s['score']}',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.manrope(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Center(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: (s['score'] as int) >= 90
                                              ? const Color(0xFFD1FAE5)
                                              : const Color(0xFFFEF3C7),
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          s['grade'] as String,
                                          style: TextStyle(
                                            fontSize: 9.5,
                                            fontWeight: FontWeight.bold,
                                            color: (s['score'] as int) >= 90
                                                ? const Color(0xFF047857)
                                                : const Color(0xFFB45309),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Catatan Wali Kelas / Pembina
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0FDF4),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFBBF7D0)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.rate_review_outlined,
                                size: 16, color: Color(0xFF047857)),
                            const SizedBox(width: 6),
                            Text(
                              isFormal
                                  ? 'Catatan Wali Kelas'
                                  : 'Catatan Ustadz Pengampu Diniyah',
                              style: GoogleFonts.manrope(
                                fontSize: 11.5,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF047857),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          isFormal
                              ? 'Alhamdulillah ananda ${santri.name} menunjukkan kedisiplinan dan capaian akademik yang sangat membanggakan di kelas. Pertahankan kebiasaan belajar dan akhlak terpuji di lingkungan madrasah.'
                              : 'Alhamdulillah ananda ${santri.name} sangat tekun dalam mengkaji kitab kuning, fasih dalam membaca pegon, dan beradab luhur terhadap para asatidz. Semoga ilmunya senantiasa berkah dan bermanfaat.',
                          style: GoogleFonts.manrope(
                            fontSize: 11,
                            color: const Color(0xFF166534),
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.close_rounded, size: 16),
                          label: const Text('Tutup'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF475569),
                            side: const BorderSide(color: Color(0xFFCBD5E1)),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  isFormal
                                      ? 'Mengunduh Salinan Rapor Formal ${santri.name} (PDF)...'
                                      : 'Mengunduh Salinan Rapor Diniyah ${santri.name} (PDF)...',
                                ),
                                backgroundColor: AppColors.primary,
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                          icon: const Icon(Icons.picture_as_pdf_rounded,
                              size: 16, color: Colors.white),
                          label: Text(
                            'Unduh Salinan Rapor (PDF)',
                            style: GoogleFonts.manrope(
                              fontWeight: FontWeight.bold,
                              fontSize: 11.5,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard({
    required String label,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Color bgColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: GoogleFonts.manrope(
                  fontSize: 9.5,
                  color: const Color(0xFF64748B),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: bgColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 12, color: color),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.manrope(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            subtitle,
            style: GoogleFonts.manrope(
              fontSize: 9,
              color: const Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAbsenceTag(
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
              fontSize: 13,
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

  static List<Map<String, dynamic>> _getFormalSubjects(bool isDaffa) {
    if (isDaffa) {
      return const [
        {'name': 'Al-Qur\'an Hadits', 'category': 'Agama Islam', 'kkm': 75, 'score': 94, 'grade': 'A'},
        {'name': 'Aqidah Akhlaq', 'category': 'Agama Islam', 'kkm': 75, 'score': 92, 'grade': 'A'},
        {'name': 'Fiqih Ibadah & Muamalah', 'category': 'Agama Islam', 'kkm': 75, 'score': 90, 'grade': 'A'},
        {'name': 'Sejarah Kebudayaan Islam', 'category': 'Agama Islam', 'kkm': 75, 'score': 88, 'grade': 'A'},
        {'name': 'Bahasa Arab', 'category': 'Bahasa', 'kkm': 75, 'score': 91, 'grade': 'A'},
        {'name': 'Bahasa Indonesia', 'category': 'Bahasa', 'kkm': 75, 'score': 88, 'grade': 'A'},
        {'name': 'Bahasa Inggris', 'category': 'Bahasa', 'kkm': 75, 'score': 85, 'grade': 'B+'},
        {'name': 'Matematika Peminatan', 'category': 'MIPA', 'kkm': 70, 'score': 84, 'grade': 'B+'},
        {'name': 'Fisika', 'category': 'MIPA', 'kkm': 70, 'score': 86, 'grade': 'B+'},
        {'name': 'Kimia', 'category': 'MIPA', 'kkm': 70, 'score': 83, 'grade': 'B+'},
        {'name': 'Biologi', 'category': 'MIPA', 'kkm': 70, 'score': 87, 'grade': 'A'},
      ];
    } else {
      return const [
        {'name': 'Al-Qur\'an Hadits', 'category': 'Agama Islam', 'kkm': 75, 'score': 96, 'grade': 'A'},
        {'name': 'Aqidah Akhlaq', 'category': 'Agama Islam', 'kkm': 75, 'score': 95, 'grade': 'A'},
        {'name': 'Fiqih Putri', 'category': 'Agama Islam', 'kkm': 75, 'score': 93, 'grade': 'A'},
        {'name': 'Sejarah Kebudayaan Islam', 'category': 'Agama Islam', 'kkm': 75, 'score': 90, 'grade': 'A'},
        {'name': 'Bahasa Arab', 'category': 'Bahasa', 'kkm': 75, 'score': 94, 'grade': 'A'},
        {'name': 'Bahasa Indonesia', 'category': 'Bahasa', 'kkm': 75, 'score': 91, 'grade': 'A'},
        {'name': 'Bahasa Inggris', 'category': 'Bahasa', 'kkm': 75, 'score': 89, 'grade': 'A'},
        {'name': 'Matematika MTs', 'category': 'Sains', 'kkm': 70, 'score': 88, 'grade': 'A'},
        {'name': 'Ilmu Pengetahuan Alam (IPA)', 'category': 'Sains', 'kkm': 70, 'score': 92, 'grade': 'A'},
        {'name': 'Ilmu Pengetahuan Sosial (IPS)', 'category': 'Sosial', 'kkm': 70, 'score': 90, 'grade': 'A'},
      ];
    }
  }

  static List<Map<String, dynamic>> _getDiniyahSubjects(bool isDaffa) {
    if (isDaffa) {
      return const [
        {'name': 'Fathul Qorib Al-Mujib', 'category': 'Fan Fiqih Syafi\'i', 'kkm': 75, 'score': 92, 'grade': 'Mumtaz'},
        {'name': 'Al-Ajrumiyyah & Matan Imrithi', 'category': 'Fan Nahwu / Tata Bahasa', 'kkm': 75, 'score': 90, 'grade': 'Jayyid Jiddan'},
        {'name': 'Al-Amtsilah At-Tashrifiyyah', 'category': 'Fan Shorof / Morfologi', 'kkm': 75, 'score': 88, 'grade': 'Jayyid Jiddan'},
        {'name': 'Ta\'limul Muta\'allim', 'category': 'Fan Akhlaq & Adab Santri', 'kkm': 75, 'score': 95, 'grade': 'Mumtaz'},
        {'name': 'Aqidatul Awwam', 'category': 'Fan Tauhid / Teologi', 'kkm': 75, 'score': 93, 'grade': 'Mumtaz'},
        {'name': 'Al-Arba\'in An-Nawawiyyah', 'category': 'Fan Hadits Nabawi', 'kkm': 75, 'score': 89, 'grade': 'Jayyid Jiddan'},
        {'name': 'Khulashoh Nurul Yaqin', 'category': 'Fan Tarikh / Sejarah Nabi', 'kkm': 75, 'score': 87, 'grade': 'Jayyid Jiddan'},
      ];
    } else {
      return const [
        {'name': 'Safinatun Najah & Sullamut Taufiq', 'category': 'Fan Fiqih Dasar', 'kkm': 75, 'score': 94, 'grade': 'Mumtaz'},
        {'name': 'Al-Ajrumiyyah', 'category': 'Fan Nahwu Dasar', 'kkm': 75, 'score': 91, 'grade': 'Jayyid Jiddan'},
        {'name': 'Tashrif Lughawi & Ishthilahi', 'category': 'Fan Shorof Dasar', 'kkm': 75, 'score': 89, 'grade': 'Jayyid Jiddan'},
        {'name': 'Taisirul Khalaq & Akhlaq Lil Banat', 'category': 'Fan Adab Santri Putri', 'kkm': 75, 'score': 96, 'grade': 'Mumtaz'},
        {'name': 'Aqidatul Awwam & Tijan Darori', 'category': 'Fan Aqidah', 'kkm': 75, 'score': 93, 'grade': 'Mumtaz'},
        {'name': 'Al-Hadits Al-Arba\'in', 'category': 'Fan Hadits', 'kkm': 75, 'score': 90, 'grade': 'Jayyid Jiddan'},
      ];
    }
  }
}
