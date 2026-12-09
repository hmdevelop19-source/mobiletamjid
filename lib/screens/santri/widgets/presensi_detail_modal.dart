import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';
import '../../../models/santri_model.dart';
import '../../../models/presensi_log_model.dart';

class PresensiDetailModal extends StatefulWidget {
  final SantriModel santri;
  final PresensiCategory initialCategory;
  final String? customTitle;

  const PresensiDetailModal({
    super.key,
    required this.santri,
    this.initialCategory = PresensiCategory.formal,
    this.customTitle,
  });

  static void show(
    BuildContext context, {
    required SantriModel santri,
    PresensiCategory initialCategory = PresensiCategory.formal,
    String? title,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => PresensiDetailModal(
        santri: santri,
        initialCategory: initialCategory,
        customTitle: title,
      ),
    );
  }

  @override
  State<PresensiDetailModal> createState() => _PresensiDetailModalState();
}

class _PresensiDetailModalState extends State<PresensiDetailModal> {
  late PresensiCategory _selectedCategory;
  PresensiStatus? _statusFilter; // null = semua

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
  }

  @override
  Widget build(BuildContext context) {
    final allLogs = PresensiLogItem.getMockLogs(widget.santri.id,
        category: _selectedCategory);

    final filteredLogs = _statusFilter == null
        ? allLogs
        : allLogs.where((l) => l.status == _statusFilter).toList();

    // Summary counts for current category
    final hadirCount =
        allLogs.where((l) => l.status == PresensiStatus.hadir).length;
    final izinCount =
        allLogs.where((l) => l.status == PresensiStatus.izin).length;
    final sakitCount =
        allLogs.where((l) => l.status == PresensiStatus.sakit).length;
    final alpaCount =
        allLogs.where((l) => l.status == PresensiStatus.alpa).length;

    final attendanceRate = _getAttendanceRate(_selectedCategory);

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

          // Header
          Container(
            margin: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: AppColors.heroCardGradient,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF064E3B).withValues(alpha: 0.25),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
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
                              'LOG DETAIL PRESENSI & KEHADIRAN',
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
                            (_selectedCategory == widget.initialCategory && widget.customTitle != null)
                                ? widget.customTitle!
                                : 'Detail ${_getCategoryTitle(_selectedCategory)}',
                            style: GoogleFonts.manrope(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${widget.santri.name} • NISN: ${widget.santri.nisn}',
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

                // Attendance Rate Summary Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.verified_rounded,
                            size: 15, color: Color(0xFFFDE68A)),
                        const SizedBox(width: 6),
                        Text(
                          'Tingkat Kehadiran: ',
                          style: GoogleFonts.manrope(
                            fontSize: 11,
                            color: Colors.white70,
                          ),
                        ),
                        Text(
                          attendanceRate,
                          style: GoogleFonts.manrope(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'TA 2024/2025',
                        style: GoogleFonts.manrope(
                          fontSize: 9.5,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Category Switcher Pills
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: [
                  _buildCategoryChip('KBM Formal', PresensiCategory.formal,
                      Icons.school_outlined),
                  const SizedBox(width: 8),
                  _buildCategoryChip('Halaqah Diniyah',
                      PresensiCategory.diniyah, Icons.auto_stories_outlined),
                  const SizedBox(width: 8),
                  _buildCategoryChip('Asrama PPMU', PresensiCategory.asrama,
                      Icons.hotel_outlined),
                  const SizedBox(width: 8),
                  _buildCategoryChip('Ubudiyah Sholat',
                      PresensiCategory.ubudiyah, Icons.mosque_outlined),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Status Filter Chips (Semua, Alpa, Sakit, Izin, Hadir)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _buildStatusFilterChip('Semua (${allLogs.length})', null,
                    const Color(0xFF475569), const Color(0xFFF1F5F9)),
                const SizedBox(width: 6),
                _buildStatusFilterChip('Alpa ($alpaCount)', PresensiStatus.alpa,
                    const Color(0xFFE11D48), const Color(0xFFFFF1F2)),
                const SizedBox(width: 6),
                _buildStatusFilterChip('Sakit ($sakitCount)',
                    PresensiStatus.sakit, const Color(0xFF0284C7),
                    const Color(0xFFF0F9FF)),
                const SizedBox(width: 6),
                _buildStatusFilterChip('Izin ($izinCount)', PresensiStatus.izin,
                    const Color(0xFFD97706), const Color(0xFFFFFBEB)),
                const SizedBox(width: 6),
                _buildStatusFilterChip('Hadir ($hadirCount)',
                    PresensiStatus.hadir, const Color(0xFF047857),
                    const Color(0xFFECFDF5)),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Scrollable List of Logs
          Expanded(
            child: filteredLogs.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _statusFilter == PresensiStatus.alpa
                                ? Icons.verified_user_rounded
                                : Icons.event_busy_rounded,
                            size: 48,
                            color: _statusFilter == PresensiStatus.alpa
                                ? const Color(0xFF047857)
                                : const Color(0xFF94A3B8),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            _statusFilter == PresensiStatus.alpa
                                ? 'Alhamdulillah, Nihil Catatan Alpa!'
                                : 'Tidak ada data presensi pada filter ini',
                            style: GoogleFonts.manrope(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF334155),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _statusFilter == PresensiStatus.alpa
                                ? 'Santri senantiasa tertib dan disiplin dalam mengikuti kegiatan.'
                                : 'Silakan pilih filter status yang lain.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.manrope(
                              fontSize: 11,
                              color: const Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: filteredLogs.length,
                    itemBuilder: (context, idx) {
                      final item = filteredLogs[idx];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: item.status == PresensiStatus.alpa
                                ? const Color(0xFFFDA4AF)
                                : const Color(0xFFE2E8F0),
                            width: item.status == PresensiStatus.alpa ? 1.5 : 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.02),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Top Row: Date, Time & Status Pill
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(item.statusIcon,
                                        size: 16, color: item.statusColor),
                                    const SizedBox(width: 6),
                                    Text(
                                      item.date,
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
                                      horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: item.statusBgColor,
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                        color: item.statusColor
                                            .withValues(alpha: 0.3)),
                                  ),
                                  child: Text(
                                    item.statusLabel,
                                    style: GoogleFonts.manrope(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: item.statusColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),

                            // Session & Time
                            Row(
                              children: [
                                const Icon(Icons.schedule_rounded,
                                    size: 13, color: Color(0xFF64748B)),
                                const SizedBox(width: 4),
                                Text(
                                  item.time,
                                  style: GoogleFonts.robotoMono(
                                    fontSize: 10.5,
                                    color: const Color(0xFF64748B),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    '•  ${item.sessionTitle}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.manrope(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF334155),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),

                            // Note Box
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                color: item.status == PresensiStatus.alpa
                                    ? const Color(0xFFFFF1F2)
                                    : const Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: item.status == PresensiStatus.alpa
                                      ? const Color(0xFFFECDD3)
                                      : const Color(0xFFE2E8F0),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.note,
                                    style: GoogleFonts.manrope(
                                      fontSize: 11,
                                      color: item.status == PresensiStatus.alpa
                                          ? const Color(0xFF9F1239)
                                          : const Color(0xFF475569),
                                      height: 1.35,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Dicatat oleh: ${item.recordedBy}',
                                    style: GoogleFonts.manrope(
                                      fontSize: 9.5,
                                      color: const Color(0xFF94A3B8),
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(
      String label, PresensiCategory cat, IconData icon) {
    final isCur = _selectedCategory == cat;
    return InkWell(
      onTap: () {
        setState(() {
          _selectedCategory = cat;
          _statusFilter = null; // reset filter
        });
      },
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isCur ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isCur ? AppColors.primary : const Color(0xFFCBD5E1),
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 14,
              color: isCur ? Colors.white : const Color(0xFF64748B),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.manrope(
                fontSize: 11,
                fontWeight: isCur ? FontWeight.bold : FontWeight.w600,
                color: isCur ? Colors.white : const Color(0xFF475569),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusFilterChip(
      String label, PresensiStatus? status, Color color, Color bgColor) {
    final isCur = _statusFilter == status;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _statusFilter = status),
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: isCur ? color : bgColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isCur ? color : color.withValues(alpha: 0.3),
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.manrope(
                fontSize: 9.5,
                fontWeight: FontWeight.bold,
                color: isCur ? Colors.white : color,
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _getCategoryTitle(PresensiCategory cat) {
    switch (cat) {
      case PresensiCategory.formal:
        return 'Presensi KBM Formal';
      case PresensiCategory.diniyah:
        return 'Presensi Halaqah Diniyah';
      case PresensiCategory.asrama:
        return 'Presensi Asrama PPMU';
      case PresensiCategory.ubudiyah:
        return 'Presensi Ubudiyah Sholat';
    }
  }

  String _getAttendanceRate(PresensiCategory cat) {
    switch (cat) {
      case PresensiCategory.formal:
        return widget.santri.formalAttendanceRate;
      case PresensiCategory.diniyah:
        return widget.santri.diniyahAttendanceRate;
      case PresensiCategory.asrama:
        return widget.santri.asramaAttendanceRate;
      case PresensiCategory.ubudiyah:
        return widget.santri.ubudiyahAttendanceRate;
    }
  }
}
