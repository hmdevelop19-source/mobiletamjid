import 'package:flutter/material.dart';

enum PresensiCategory {
  formal, // KBM Sekolah Formal
  diniyah, // Halaqah Diniyah Takmiliyah
  asrama, // Apel & Kegiatan Asrama
  ubudiyah, // Sholat Berjamaah 5 Waktu & Wirid
}

enum PresensiStatus {
  hadir,
  izin,
  sakit,
  alpa,
}

class PresensiLogItem {
  final String id;
  final String date; // e.g. "Kamis, 24 Okt 2024"
  final String dayName; // e.g. "Kamis"
  final String fullDate; // e.g. "24/10/2024"
  final String time; // e.g. "07.15 - 08.45 WIB"
  final String sessionTitle; // e.g. "Sesi 1-2: Al-Qur'an Hadits"
  final PresensiCategory category;
  final PresensiStatus status;
  final String note; // e.g. "Hadir tepat waktu di kelas"
  final String recordedBy; // e.g. "Wali Kelas Ust. Ahmad Zaki"

  const PresensiLogItem({
    required this.id,
    required this.date,
    required this.dayName,
    required this.fullDate,
    required this.time,
    required this.sessionTitle,
    required this.category,
    required this.status,
    required this.note,
    this.recordedBy = 'Biro Terkait PPMU',
  });

  String get categoryLabel {
    switch (category) {
      case PresensiCategory.formal:
        return 'KBM Formal';
      case PresensiCategory.diniyah:
        return 'Halaqah Diniyah';
      case PresensiCategory.asrama:
        return 'Asrama';
      case PresensiCategory.ubudiyah:
        return 'Ubudiyah';
    }
  }

  String get statusLabel {
    switch (status) {
      case PresensiStatus.hadir:
        return 'HADIR';
      case PresensiStatus.izin:
        return 'IZIN';
      case PresensiStatus.sakit:
        return 'SAKIT';
      case PresensiStatus.alpa:
        return 'ALPA';
    }
  }

  Color get statusColor {
    switch (status) {
      case PresensiStatus.hadir:
        return const Color(0xFF047857); // Emerald 700
      case PresensiStatus.izin:
        return const Color(0xFFD97706); // Amber 600
      case PresensiStatus.sakit:
        return const Color(0xFF0284C7); // Sky 600
      case PresensiStatus.alpa:
        return const Color(0xFFE11D48); // Rose 600
    }
  }

  Color get statusBgColor {
    switch (status) {
      case PresensiStatus.hadir:
        return const Color(0xFFECFDF5);
      case PresensiStatus.izin:
        return const Color(0xFFFFFBEB);
      case PresensiStatus.sakit:
        return const Color(0xFFF0F9FF);
      case PresensiStatus.alpa:
        return const Color(0xFFFFF1F2);
    }
  }

  IconData get statusIcon {
    switch (status) {
      case PresensiStatus.hadir:
        return Icons.check_circle_rounded;
      case PresensiStatus.izin:
        return Icons.assignment_late_rounded;
      case PresensiStatus.sakit:
        return Icons.local_hospital_rounded;
      case PresensiStatus.alpa:
        return Icons.cancel_rounded;
    }
  }

  static List<PresensiLogItem> getMockLogs(String santriId, {PresensiCategory? category}) {
    final isDaffa = santriId.toLowerCase().contains('daffa');

    List<PresensiLogItem> allLogs = [];

    if (isDaffa) {
      // 1. KBM FORMAL DAFFA
      allLogs.addAll([
        const PresensiLogItem(
          id: 'kf-1',
          date: 'Kamis, 24 Okt 2024',
          dayName: 'Kamis',
          fullDate: '24/10/2024',
          time: '07.15 - 08.45 WIB',
          sessionTitle: 'Sesi 1-2: Al-Qur\'an Hadits (MA)',
          category: PresensiCategory.formal,
          status: PresensiStatus.hadir,
          note: 'Hadir tepat waktu di kelas XI-A, aktif dalam kajian tafsir ayat ahkam.',
          recordedBy: 'Ust. Ahmad Zaki, S.Pd.I',
        ),
        const PresensiLogItem(
          id: 'kf-2',
          date: 'Rabu, 23 Okt 2024',
          dayName: 'Rabu',
          fullDate: '23/10/2024',
          time: '10.00 - 11.30 WIB',
          sessionTitle: 'Sesi 3-4: Bahasa Arab (MA)',
          category: PresensiCategory.formal,
          status: PresensiStatus.hadir,
          note: 'Hadir tepat waktu, menyelesaikan latihan insya\' dengan baik.',
          recordedBy: 'Ust. M. Syukron, M.Pd',
        ),
        const PresensiLogItem(
          id: 'kf-3',
          date: 'Selasa, 22 Okt 2024',
          dayName: 'Selasa',
          fullDate: '22/10/2024',
          time: '07.15 - 08.45 WIB',
          sessionTitle: 'Sesi 1-2: Matematika Peminatan (MA)',
          category: PresensiCategory.formal,
          status: PresensiStatus.izin,
          note: 'Dispensasi resmi delegasi madrasah untuk persiapan musabaqah MQK.',
          recordedBy: 'Biro Kesiswaan MA Miftahul Ulum',
        ),
        const PresensiLogItem(
          id: 'kf-4',
          date: 'Senin, 21 Okt 2024',
          dayName: 'Senin',
          fullDate: '21/10/2024',
          time: '11.00 - 12.30 WIB',
          sessionTitle: 'Sesi 5-6: Fiqih Ibadah & Muamalah',
          category: PresensiCategory.formal,
          status: PresensiStatus.hadir,
          note: 'Hadir tepat waktu di kelas.',
          recordedBy: 'Ust. Ahmad Zaki, S.Pd.I',
        ),
        const PresensiLogItem(
          id: 'kf-5',
          date: 'Kamis, 17 Okt 2024',
          dayName: 'Kamis',
          fullDate: '17/10/2024',
          time: '07.15 - 12.30 WIB',
          sessionTitle: 'KBM Pagi Sesi 1-6',
          category: PresensiCategory.formal,
          status: PresensiStatus.sakit,
          note: 'Sakit flu dan demam tinggi, rawat inap di Poskestren PPMU (Surat dr. H. Faruq terlampir).',
          recordedBy: 'Petugas Poskestren PPMU',
        ),
        const PresensiLogItem(
          id: 'kf-6',
          date: 'Rabu, 16 Okt 2024',
          dayName: 'Rabu',
          fullDate: '16/10/2024',
          time: '08.45 - 10.15 WIB',
          sessionTitle: 'Sesi 2-3: Bahasa Indonesia (MA)',
          category: PresensiCategory.formal,
          status: PresensiStatus.hadir,
          note: 'Hadir tepat waktu di kelas.',
          recordedBy: 'Ust. Khoirudin, S.Pd',
        ),
        const PresensiLogItem(
          id: 'kf-7',
          date: 'Selasa, 08 Okt 2024',
          dayName: 'Selasa',
          fullDate: '08/10/2024',
          time: '07.15 - 08.45 WIB',
          sessionTitle: 'Sesi 1: Fisika Peminatan (MA)',
          category: PresensiCategory.formal,
          status: PresensiStatus.izin,
          note: 'Izin kunjungan wali santri di ruang tamu kantor madrasah (kartu sambangan valid).',
          recordedBy: 'Wali Kelas Ust. Ahmad Zaki',
        ),
        const PresensiLogItem(
          id: 'kf-8',
          date: 'Kamis, 05 Sep 2024',
          dayName: 'Kamis',
          fullDate: '05/09/2024',
          time: '07.15 - 08.45 WIB',
          sessionTitle: 'Sesi 1: Biologi (MA)',
          category: PresensiCategory.formal,
          status: PresensiStatus.alpa,
          note: 'Terlambat memasuki gerbang madrasah melebihi toleransi 15 menit tanpa surat keterangan piket.',
          recordedBy: 'Tim Tatib KBM MA PPMU',
        ),
      ]);

      // 2. HALAQAH DINIYAH DAFFA
      allLogs.addAll([
        const PresensiLogItem(
          id: 'kd-1',
          date: 'Kamis, 24 Okt 2024',
          dayName: 'Kamis',
          fullDate: '24/10/2024',
          time: '15.30 - 16.45 WIB',
          sessionTitle: 'Sorogan Sore: Kitab Fathul Qorib Al-Mujib',
          category: PresensiCategory.diniyah,
          status: PresensiStatus.hadir,
          note: 'Membaca matan dan syarah bab Jinayat di hadapan penguji halaqah.',
          recordedBy: 'K.H. Khoirul Anam, Lc',
        ),
        const PresensiLogItem(
          id: 'kd-2',
          date: 'Rabu, 23 Okt 2024',
          dayName: 'Rabu',
          fullDate: '23/10/2024',
          time: '05.15 - 06.15 WIB',
          sessionTitle: 'Wetonan Pagi: Kitab Matan Imrithi (Nahwu)',
          category: PresensiCategory.diniyah,
          status: PresensiStatus.hadir,
          note: 'Hadir halaqah wetonan serambi masjid agung.',
          recordedBy: 'Ust. H. Badrus Zaman',
        ),
        const PresensiLogItem(
          id: 'kd-3',
          date: 'Selasa, 22 Okt 2024',
          dayName: 'Selasa',
          fullDate: '22/10/2024',
          time: '18.30 - 19.30 WIB',
          sessionTitle: 'Kajian Malam: Kitab Ta\'limul Muta\'allim',
          category: PresensiCategory.diniyah,
          status: PresensiStatus.hadir,
          note: 'Hadir tepat waktu di majelis taklim asrama.',
          recordedBy: 'Ust. M. Ridwan',
        ),
        const PresensiLogItem(
          id: 'kd-4',
          date: 'Senin, 21 Okt 2024',
          dayName: 'Senin',
          fullDate: '21/10/2024',
          time: '15.30 - 16.45 WIB',
          sessionTitle: 'Sorogan Sore: Al-Amtsilah At-Tashrifiyyah',
          category: PresensiCategory.diniyah,
          status: PresensiStatus.izin,
          note: 'Dispensasi persiapan kepanitiaan Pekan Imtihan PPMU.',
          recordedBy: 'Biro Madrasah Diniyah Takmiliyah',
        ),
        const PresensiLogItem(
          id: 'kd-5',
          date: 'Sabtu, 19 Okt 2024',
          dayName: 'Sabtu',
          fullDate: '19/10/2024',
          time: '05.15 - 06.15 WIB',
          sessionTitle: 'Wetonan Pagi: Kitab Aqidatul Awwam',
          category: PresensiCategory.diniyah,
          status: PresensiStatus.hadir,
          note: 'Hadir menyimak hafalan nadhom tauhid.',
          recordedBy: 'Ust. H. Badrus Zaman',
        ),
        const PresensiLogItem(
          id: 'kd-6',
          date: 'Rabu, 16 Okt 2024',
          dayName: 'Rabu',
          fullDate: '16/10/2024',
          time: '15.30 - 16.45 WIB',
          sessionTitle: 'Sorogan Sore: Kitab Fathul Qorib Al-Mujib',
          category: PresensiCategory.diniyah,
          status: PresensiStatus.sakit,
          note: 'Istirahat di bilik asrama dalam masa observasi poskestren.',
          recordedBy: 'K.H. Khoirul Anam, Lc',
        ),
        const PresensiLogItem(
          id: 'kd-7',
          date: 'Kamis, 19 Sep 2024',
          dayName: 'Kamis',
          fullDate: '19/09/2024',
          time: '15.30 - 16.45 WIB',
          sessionTitle: 'Sorogan Sore: Kitab Fathul Qorib',
          category: PresensiCategory.diniyah,
          status: PresensiStatus.alpa,
          note: 'Tidak hadir di majelis sorogan tanpa surat permohonan izin dari musyrif.',
          recordedBy: 'Biro Diniyah Takmiliyah',
        ),
      ]);

      // 3. ASRAMA DAFFA
      allLogs.addAll([
        const PresensiLogItem(
          id: 'ka-1',
          date: 'Kamis, 24 Okt 2024',
          dayName: 'Kamis',
          fullDate: '24/10/2024',
          time: '21.45 - 22.00 WIB',
          sessionTitle: 'Apel Presensi Malam Kamar G-07',
          category: PresensiCategory.asrama,
          status: PresensiStatus.hadir,
          note: 'Hadir lengkap di kamar bersama 8 santri, doa bersama dipimpin Ro\'is ghorfah.',
          recordedBy: 'Ust. M. Ridwan (Musyrif)',
        ),
        const PresensiLogItem(
          id: 'ka-2',
          date: 'Rabu, 23 Okt 2024',
          dayName: 'Rabu',
          fullDate: '23/10/2024',
          time: '06.15 - 07.00 WIB',
          sessionTitle: 'Ro\'an & Kerja Bakti Kebersihan Kamar & Blok',
          category: PresensiCategory.asrama,
          status: PresensiStatus.hadir,
          note: 'Membersihkan selasar lantai 2 Asrama Al-Ghazali, predikat sangat bersih.',
          recordedBy: 'Sie Kebersihan Asrama',
        ),
        const PresensiLogItem(
          id: 'ka-3',
          date: 'Selasa, 22 Okt 2024',
          dayName: 'Selasa',
          fullDate: '22/10/2024',
          time: '21.45 - 22.00 WIB',
          sessionTitle: 'Apel Presensi Malam Kamar G-07',
          category: PresensiCategory.asrama,
          status: PresensiStatus.hadir,
          note: 'Hadir lengkap sebelum jam malam dibunyikan.',
          recordedBy: 'Ust. M. Ridwan (Musyrif)',
        ),
        const PresensiLogItem(
          id: 'ka-4',
          date: 'Senin, 21 Okt 2024',
          dayName: 'Senin',
          fullDate: '21/10/2024',
          time: '20.00 - 21.30 WIB',
          sessionTitle: 'Takror / Belajar Mandiri Terbimbing di Kamar',
          category: PresensiCategory.asrama,
          status: PresensiStatus.hadir,
          note: 'Mengikuti takror qawa\'id nahwu bersama teman sekamar.',
          recordedBy: 'Ahmad Fauzi (Ketua Kamar)',
        ),
        const PresensiLogItem(
          id: 'ka-5',
          date: 'Sabtu, 19 Okt 2024',
          dayName: 'Sabtu',
          fullDate: '19/10/2024',
          time: '21.45 - 22.00 WIB',
          sessionTitle: 'Apel Presensi Malam Kamar G-07',
          category: PresensiCategory.asrama,
          status: PresensiStatus.izin,
          note: 'Piket dinas bantuan dapur umum pondok dalam rangka haul akbar.',
          recordedBy: 'Sie Keamanan Pondok',
        ),
        const PresensiLogItem(
          id: 'ka-6',
          date: 'Rabu, 16 Okt 2024',
          dayName: 'Rabu',
          fullDate: '16/10/2024',
          time: '21.45 - 22.00 WIB',
          sessionTitle: 'Apel Presensi Malam Kamar G-07',
          category: PresensiCategory.asrama,
          status: PresensiStatus.sakit,
          note: 'Istirahat di tempat tidur kamar dengan pengawasan musyrif asrama.',
          recordedBy: 'Ust. M. Ridwan (Musyrif)',
        ),
        const PresensiLogItem(
          id: 'ka-7',
          date: 'Sabtu, 28 Sep 2024',
          dayName: 'Sabtu',
          fullDate: '28/09/2024',
          time: '21.45 - 22.00 WIB',
          sessionTitle: 'Apel Presensi Malam Kamar G-07',
          category: PresensiCategory.asrama,
          status: PresensiStatus.alpa,
          note: 'Belum kembali ke bilik kamar saat bel jam malam berbunyi, terlambat 25 menit.',
          recordedBy: 'Biro Keamanan PPMU',
        ),
      ]);

      // 4. UBUDIYAH DAFFA (SHOLAT BERJAMAAH 5 WAKTU)
      allLogs.addAll([
        const PresensiLogItem(
          id: 'ku-1',
          date: 'Jumat, 25 Okt 2024',
          dayName: 'Jumat',
          fullDate: '25/10/2024',
          time: '04.15 - 05.00 WIB',
          sessionTitle: 'Sholat Subuh Berjamaah & Wirid Rotibul Haddad',
          category: PresensiCategory.ubudiyah,
          status: PresensiStatus.hadir,
          note: 'Hadir di saf depan Masjid Jami\' PPMU Panyeppen.',
          recordedBy: 'Pengurus Ubudiyah Pondok',
        ),
        const PresensiLogItem(
          id: 'ku-2',
          date: 'Kamis, 24 Okt 2024',
          dayName: 'Kamis',
          fullDate: '24/10/2024',
          time: '19.15 - 20.00 WIB',
          sessionTitle: 'Sholat Isya Berjamaah & Takror Nadhom',
          category: PresensiCategory.ubudiyah,
          status: PresensiStatus.hadir,
          note: 'Hadir berjamaah tepat waktu.',
          recordedBy: 'Pengurus Ubudiyah Pondok',
        ),
        const PresensiLogItem(
          id: 'ku-3',
          date: 'Kamis, 24 Okt 2024',
          dayName: 'Kamis',
          fullDate: '24/10/2024',
          time: '17.50 - 18.45 WIB',
          sessionTitle: 'Sholat Maghrib & Dzikir Bersama',
          category: PresensiCategory.ubudiyah,
          status: PresensiStatus.hadir,
          note: 'Hadir berjamaah dan wirid.',
          recordedBy: 'Pengurus Ubudiyah Pondok',
        ),
        const PresensiLogItem(
          id: 'ku-4',
          date: 'Kamis, 24 Okt 2024',
          dayName: 'Kamis',
          fullDate: '24/10/2024',
          time: '15.15 - 15.45 WIB',
          sessionTitle: 'Sholat Ashar Berjamaah',
          category: PresensiCategory.ubudiyah,
          status: PresensiStatus.hadir,
          note: 'Hadir tepat waktu sebelum takbiratul ihram imam.',
          recordedBy: 'Pengurus Ubudiyah Pondok',
        ),
        const PresensiLogItem(
          id: 'ku-5',
          date: 'Kamis, 24 Okt 2024',
          dayName: 'Kamis',
          fullDate: '24/10/2024',
          time: '12.10 - 12.45 WIB',
          sessionTitle: 'Sholat Dzuhur Berjamaah',
          category: PresensiCategory.ubudiyah,
          status: PresensiStatus.hadir,
          note: 'Hadir berjamaah di lantai utama masjid.',
          recordedBy: 'Pengurus Ubudiyah Pondok',
        ),
        const PresensiLogItem(
          id: 'ku-6',
          date: 'Selasa, 22 Okt 2024',
          dayName: 'Selasa',
          fullDate: '22/10/2024',
          time: '15.15 - 15.45 WIB',
          sessionTitle: 'Sholat Ashar Berjamaah',
          category: PresensiCategory.ubudiyah,
          status: PresensiStatus.izin,
          note: 'Dispensasi persiapan kontingen lomba luar pesantren.',
          recordedBy: 'Biro Pengasuhan Santri',
        ),
        const PresensiLogItem(
          id: 'ku-7',
          date: 'Kamis, 17 Okt 2024',
          dayName: 'Kamis',
          fullDate: '17/10/2024',
          time: '04.15 - 05.00 WIB',
          sessionTitle: 'Sholat Subuh Berjamaah',
          category: PresensiCategory.ubudiyah,
          status: PresensiStatus.sakit,
          note: 'Sholat di poskestren/bilik karena uzur sakit demam (surat dokter sah).',
          recordedBy: 'Petugas Poskestren',
        ),
        const PresensiLogItem(
          id: 'ku-8',
          date: 'Senin, 02 Sep 2024',
          dayName: 'Senin',
          fullDate: '02/09/2024',
          time: '15.15 - 15.45 WIB',
          sessionTitle: 'Sholat Ashar Berjamaah',
          category: PresensiCategory.ubudiyah,
          status: PresensiStatus.alpa,
          note: 'Tidak ditemukan dalam saf jamaah masjid jami\' dan tidak memiliki surat izin dari musyrif.',
          recordedBy: 'Biro Ubudiyah & Keamanan PPMU',
        ),
      ]);
    } else {
      // Data untuk Siti Aisyah
      allLogs.addAll([
        const PresensiLogItem(
          id: 'kf-a1',
          date: 'Kamis, 24 Okt 2024',
          dayName: 'Kamis',
          fullDate: '24/10/2024',
          time: '07.15 - 08.45 WIB',
          sessionTitle: 'Sesi 1-2: Fiqih Putri (MTs)',
          category: PresensiCategory.formal,
          status: PresensiStatus.hadir,
          note: 'Hadir tepat waktu di kelas VIII-B MTs Putri PPMU.',
          recordedBy: 'Usth. Siti Maryam, S.Ag',
        ),
        const PresensiLogItem(
          id: 'kf-a2',
          date: 'Rabu, 23 Okt 2024',
          dayName: 'Rabu',
          fullDate: '23/10/2024',
          time: '10.00 - 11.30 WIB',
          sessionTitle: 'Sesi 3-4: Bahasa Arab (MTs)',
          category: PresensiCategory.formal,
          status: PresensiStatus.hadir,
          note: 'Hadir aktif dalam mufradat dan qira\'ah.',
          recordedBy: 'Usth. Nur Hayati, S.Pd',
        ),
        const PresensiLogItem(
          id: 'kf-a3',
          date: 'Selasa, 15 Okt 2024',
          dayName: 'Selasa',
          fullDate: '15/10/2024',
          time: '07.15 - 08.45 WIB',
          sessionTitle: 'Sesi 1-2: IPA Terpadu (MTs)',
          category: PresensiCategory.formal,
          status: PresensiStatus.izin,
          note: 'Izin sambangan orang tua di serambi perjumpaan wali putri.',
          recordedBy: 'Wali Kelas Usth. Siti Maryam',
        ),
        const PresensiLogItem(
          id: 'kf-a4',
          date: 'Senin, 09 Sep 2024',
          dayName: 'Senin',
          fullDate: '09/09/2024',
          time: '07.15 - 08.45 WIB',
          sessionTitle: 'Sesi 1-2: Matematika (MTs)',
          category: PresensiCategory.formal,
          status: PresensiStatus.alpa,
          note: 'Terlambat masuk kelas tanpa surat izin piket madrasah.',
          recordedBy: 'Tim Tatib MTs Putri PPMU',
        ),
        const PresensiLogItem(
          id: 'kd-a1',
          date: 'Kamis, 24 Okt 2024',
          dayName: 'Kamis',
          fullDate: '24/10/2024',
          time: '15.30 - 16.45 WIB',
          sessionTitle: 'Sorogan Sore: Kitab Safinatun Najah Lil Banat',
          category: PresensiCategory.diniyah,
          status: PresensiStatus.hadir,
          note: 'Hadir lancar membaca fashal bersuci.',
          recordedBy: 'Usth. Hj. Aminah',
        ),
        const PresensiLogItem(
          id: 'ka-a1',
          date: 'Kamis, 24 Okt 2024',
          dayName: 'Kamis',
          fullDate: '24/10/2024',
          time: '21.30 - 21.50 WIB',
          sessionTitle: 'Apel Presensi Malam Kamar Z-03',
          category: PresensiCategory.asrama,
          status: PresensiStatus.hadir,
          note: 'Hadir lengkap bersama 8 santriwati asrama putri.',
          recordedBy: 'Usth. Siti Halimatus Sa\'diyah',
        ),
        const PresensiLogItem(
          id: 'ku-a1',
          date: 'Jumat, 25 Okt 2024',
          dayName: 'Jumat',
          fullDate: '25/10/2024',
          time: '04.15 - 05.00 WIB',
          sessionTitle: 'Sholat Subuh Berjamaah Musholla Putri',
          category: PresensiCategory.ubudiyah,
          status: PresensiStatus.hadir,
          note: 'Hadir berjamaah tepat waktu.',
          recordedBy: 'Pengurus Ubudiyah Putri',
        ),
      ]);
    }

    if (category != null) {
      return allLogs.where((log) => log.category == category).toList();
    }
    return allLogs;
  }
}
