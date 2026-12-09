import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../state/app_state.dart';
import 'widgets/kts_card_widget.dart';
import 'widgets/pendidikan_panel.dart';
import 'widgets/kepesantrenan_panel.dart';
import 'widgets/disiplin_panel.dart';
import 'widgets/prestasi_panel.dart';

class SantriTab extends StatefulWidget {
  const SantriTab({super.key});

  @override
  State<SantriTab> createState() => _SantriTabState();
}

class _SantriTabState extends State<SantriTab> {
  final appState = AppState();
  int _activeSegmentTab = 0; // 0: Pendidikan, 1: Absensi, 2: Kedisiplinan
  late PageController _ktsPageController;

  @override
  void initState() {
    super.initState();
    _ktsPageController = PageController(
      initialPage: appState.selectedSantriIndex,
      viewportFraction: 0.94,
    );
    appState.addListener(_onStateChange);
  }

  @override
  void dispose() {
    _ktsPageController.dispose();
    appState.removeListener(_onStateChange);
    super.dispose();
  }

  void _onStateChange() {
    if (mounted) {
      if (_ktsPageController.hasClients &&
          _ktsPageController.page?.round() != appState.selectedSantriIndex) {
        _ktsPageController.jumpToPage(appState.selectedSantriIndex);
      }
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final santri = appState.selectedSantri;

    final bottomInset = MediaQuery.of(context).padding.bottom;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(16, 12, 16, 110 + bottomInset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title & Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.badge_outlined,
                      size: 20, color: AppColors.secondary),
                  const SizedBox(width: 8),
                  Text(
                    'Kartu Tanda Santri Digital',
                    style: GoogleFonts.manrope(
                      fontSize: 15,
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
                  '${appState.selectedSantriIndex + 1} dari ${appState.santriList.length} Santri',
                  style: GoogleFonts.manrope(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Horizontal KTS Cards
          SizedBox(
            height: 264,
            child: PageView.builder(
              controller: _ktsPageController,
              itemCount: appState.santriList.length,
              onPageChanged: (idx) => appState.selectSantri(idx),
              itemBuilder: (context, idx) {
                return KtsCardWidget(
                  santri: appState.santriList[idx],
                  isDaffa: idx == 0,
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
                        color: isCur ? AppColors.primary : const Color(0xFFCBD5E1),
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
          const SizedBox(height: 20),

          // Segmented 4 Tab Buttons (Pendidikan, Absensi, Disiplin, Prestasi)
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                _buildSegmentButton(
                  title: 'Pendidikan',
                  icon: Icons.school_outlined,
                  index: 0,
                ),
                _buildSegmentButton(
                  title: 'Kepesantrenan',
                  icon: Icons.mosque_outlined,
                  index: 1,
                ),
                _buildSegmentButton(
                  title: 'Disiplin',
                  icon: Icons.shield_outlined,
                  index: 2,
                ),
                _buildSegmentButton(
                  title: 'Prestasi',
                  icon: Icons.emoji_events_outlined,
                  index: 3,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Dynamic Active Panel
          if (_activeSegmentTab == 0)
            PendidikanPanel(santri: santri)
          else if (_activeSegmentTab == 1)
            KepesantrenanPanel(santri: santri)
          else if (_activeSegmentTab == 2)
            DisiplinPanel(santri: santri)
          else
            PrestasiPanel(santri: santri),
        ],
      ),
    );
  }

  Widget _buildSegmentButton({
    required String title,
    required IconData icon,
    required int index,
  }) {
    final isCur = index == _activeSegmentTab;

    return Expanded(
      child: Material(
        color: isCur ? AppColors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () => setState(() => _activeSegmentTab = index),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 13,
                  color: isCur ? Colors.white : const Color(0xFF64748B),
                ),
                const SizedBox(width: 3),
                Flexible(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.manrope(
                      fontSize: 9.5,
                      fontWeight: isCur ? FontWeight.bold : FontWeight.w600,
                      color: isCur ? Colors.white : const Color(0xFF475569),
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
}
