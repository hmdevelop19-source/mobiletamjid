import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';

class AbsensiPanel extends StatefulWidget {
  const AbsensiPanel({super.key});

  @override
  State<AbsensiPanel> createState() => _AbsensiPanelState();
}

class _AbsensiPanelState extends State<AbsensiPanel> {
  int _selectedFilterIdx = 0;

  final List<Map<String, dynamic>> _filters = [
    {
      'label': 'Bulan Ini',
      'period': 'Oktober 2024',
      'rate': '98%',
      'hadir': '184',
      'sakit': '1',
      'izin': '1',
      'alpa': '0'
    },
    {
      'label': 'September',
      'period': 'September 2024',
      'rate': '99%',
      'hadir': '192',
      'sakit': '0',
      'izin': '2',
      'alpa': '0'
    },
    {
      'label': 'Semester 2',
      'period': 'Semester Genap (2024/2025)',
      'rate': '99%',
      'hadir': '540',
      'sakit': '3',
      'izin': '2',
      'alpa': '0'
    },
    {
      'label': 'Semester 1',
      'period': 'Semester Ganjil (2024/2025)',
      'rate': '98.5%',
      'hadir': '532',
      'sakit': '2',
      'izin': '4',
      'alpa': '0'
    },
  ];

  @override
  Widget build(BuildContext context) {
    final current = _filters[_selectedFilterIdx];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 0. Pemberitahuan Tab Absensi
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
              const Icon(Icons.info_outline_rounded,
                  size: 18, color: Color(0xFF1D4ED8)),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pemberitahuan Rekapitulasi Presensi Santri',
                      style: GoogleFonts.manrope(
                        fontSize: 11.5,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E40AF),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Presensi KBM Formal, Pengajian Diniyah, dan Sholat Berjamaah 5 Waktu dicatat berkala oleh pengurus asrama.',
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

        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(Icons.event_available_rounded,
                    size: 18, color: AppColors.secondary),
                const SizedBox(width: 6),
                Text(
                  'Presensi KBM & Asrama',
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
                'Semester Genap 24/25',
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

        // Filter Bar & Quick Pills Card
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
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
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.calendar_month_rounded,
                          size: 16,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Periode Aktif',
                              style: GoogleFonts.manrope(
                                  fontSize: 10,
                                  color: const Color(0xFF64748B))),
                          Text(
                            current['period'] as String,
                            style: GoogleFonts.manrope(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.tune_rounded,
                            size: 14, color: AppColors.primary),
                        const SizedBox(width: 4),
                        Text(
                          'Filter',
                          style: GoogleFonts.manrope(
                            fontSize: 10.5,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Filter pills
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(_filters.length, (idx) {
                    final isCur = idx == _selectedFilterIdx;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedFilterIdx = idx),
                      child: Container(
                        margin: const EdgeInsets.only(right: 6),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: isCur ? AppColors.primary : const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _filters[idx]['label'] as String,
                          style: GoogleFonts.manrope(
                            fontSize: 10.5,
                            fontWeight: isCur ? FontWeight.bold : FontWeight.w600,
                            color: isCur ? Colors.white : const Color(0xFF475569),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Summary Percentage Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tingkat Kehadiran Terhitung',
                          style: GoogleFonts.manrope(
                            fontSize: 10.5,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Text(
                              current['rate'] as String,
                              style: GoogleFonts.manrope(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFFD1FAE5),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                'Sangat Baik',
                                style: GoogleFonts.manrope(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF047857),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: Color(0xFFD1FAE5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.verified_rounded,
                        color: Color(0xFF047857),
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // 4 stats grid: Hadir, Sakit, Izin, Alpa
              Row(
                children: [
                  Expanded(
                    child: _buildStatItem('Hadir', current['hadir'] as String,
                        const Color(0xFF047857), const Color(0xFFECFDF5)),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _buildStatItem('Sakit', current['sakit'] as String,
                        const Color(0xFF0284C7), const Color(0xFFF0F9FF)),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _buildStatItem('Izin', current['izin'] as String,
                        const Color(0xFFD97706), const Color(0xFFFFFBEB)),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _buildStatItem('Alpa', current['alpa'] as String,
                        const Color(0xFFE11D48), const Color(0xFFFFF1F2)),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Log Kehadiran Terakhir
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Log Kehadiran Terkini',
                style: GoogleFonts.manrope(
                  fontSize: 12.5,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 10),
              _buildAttendanceLog(
                activity: 'KBM Madrasah Pagi (Sesi 1-4)',
                time: 'Hari Ini, 07:15 - 11:30 WIB',
                status: 'Hadir',
                isSuccess: true,
              ),
              const Divider(height: 16),
              _buildAttendanceLog(
                activity: 'Shalat Subuh Berjamaah & Dzikir',
                time: 'Hari Ini, 04:10 - 05:00 WIB',
                status: 'Hadir',
                isSuccess: true,
              ),
              const Divider(height: 16),
              _buildAttendanceLog(
                activity: 'Halaqah Tahfidz & Muroja\'ah',
                time: 'Kemarin, 19:30 - 21:00 WIB',
                status: 'Hadir',
                isSuccess: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem(
      String label, String count, Color color, Color bgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            count,
            style: GoogleFonts.manrope(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.manrope(
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceLog({
    required String activity,
    required String time,
    required String status,
    required bool isSuccess,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              activity,
              style: GoogleFonts.manrope(
                fontSize: 11.5,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              time,
              style: GoogleFonts.manrope(
                fontSize: 10,
                color: const Color(0xFF64748B),
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: isSuccess ? const Color(0xFFD1FAE5) : const Color(0xFFFEF3C7),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            status,
            style: GoogleFonts.manrope(
              fontSize: 9.5,
              fontWeight: FontWeight.bold,
              color: isSuccess
                  ? const Color(0xFF047857)
                  : const Color(0xFFB45309),
            ),
          ),
        ),
      ],
    );
  }
}
