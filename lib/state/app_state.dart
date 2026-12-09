import 'package:flutter/material.dart';
import '../models/santri_model.dart';
import '../models/wali_model.dart';
import '../models/transaction_model.dart';
import '../models/bill_model.dart';
import '../models/announcement_model.dart';

class AppState extends ChangeNotifier {
  static final AppState _instance = AppState._internal();
  factory AppState() => _instance;

  AppState._internal() {
    _initializeData();
  }

  bool _isLoggedIn = true;
  int _currentNavIndex = 0;
  int _selectedSantriIndex = 0;
  bool _isSaldoVisible = true;
  int _dailyLimit = 25000;
  bool _isBiometricEnabled = true;
  bool _isWaNotificationEnabled = true;

  late WaliModel _wali;
  late List<SantriModel> _santriList;
  late List<TransactionModel> _transactions;
  late List<BillModel> _bills;
  late List<AnnouncementModel> _announcements;

  // Getters
  bool get isLoggedIn => _isLoggedIn;
  int get currentNavIndex => _currentNavIndex;
  int get selectedSantriIndex => _selectedSantriIndex;
  bool get isSaldoVisible => _isSaldoVisible;
  int get dailyLimit => _dailyLimit;
  bool get isBiometricEnabled => _isBiometricEnabled;
  bool get isWaNotificationEnabled => _isWaNotificationEnabled;

  WaliModel get wali => _wali;
  List<SantriModel> get santriList => _santriList;
  SantriModel get selectedSantri => _santriList[_selectedSantriIndex];
  List<TransactionModel> get transactions => _transactions;
  List<BillModel> get bills => _bills;
  List<AnnouncementModel> get announcements => _announcements;

  List<TransactionModel> get selectedSantriTransactions =>
      _transactions.where((t) => t.santriId == selectedSantri.id).toList();

  List<TransactionModel> get selectedSantriExpenses => _transactions
      .where((t) =>
          t.santriId == selectedSantri.id && t.type == TransactionType.expense)
      .toList();

  List<TransactionModel> get selectedSantriOfficialTransactions => _transactions
      .where((t) =>
          t.santriId == selectedSantri.id &&
          (t.type == TransactionType.topUp ||
              t.type == TransactionType.billPayment))
      .toList();

  List<BillModel> get selectedSantriBills =>
      _bills.where((b) => b.santriId == selectedSantri.id).toList();

  void _initializeData() {
    _wali = const WaliModel(
      name: 'Mat Sawi',
      nik: '3672828202729272',
      phone: '+62 812-3456-7890',
      role: 'Wali Murid Utama',
      relationship: 'Ayah Kandung',
      address: 'Dusun Barat, Desa Tonjung, Kec. Burneh',
      city: 'Bangkalan, Jawa Timur',
      occupation: 'Wiraswasta / Pedagang',
      connectedSince: 'Juli 2021',
      photoUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBl31uxS5NMSPK7R0On481rplIGh2VJzrKKeKAflX4AfCAezslWQRWi45V_tn_xrEG-YNbh2vFVLyVUU1L6o2n1lPcS3h6iQdITQ8LA3rgZNd0PWYrHyXsMTnNrT1M-uRTbbqOAOmdW74tUlE3qRYxPzyR4NB9nDH1QQsXZBWWqNxPFDeouBPPn1tBEaCkay0wgdE76LFz1NON2t8tZjjvOZYLF7ulXyOUv2od_P0jg',
      isVerified: true,
    );

    _santriList = [
      const SantriModel(
        id: 'daffa',
        name: 'Daffa Ibnu Hafiz',
        nickname: 'Daffa',
        nis: '14440197133',
        nisn: '0084920192',
        grade: 'Kelas XI-A (MA)',
        school: 'Madrasah Aliyah Miftahul Ulum',
        dorm: 'Asrama Al-Faruq • Kamar 07',
        statusKbm: 'Hadir KBM Pagi',
        balance: 380000,
        birthDate: '08 Jun 2016',
        origin: 'Tonjung, Bangkalan, Madura',
        joinedDate: 'Juli 2022',
        teacher: 'Ust. Ahmad Zaki, S.Pd.I',
        warden: 'Ust. M. Syukron',
        tahfidzProgress: '6 Juz Mutqin (Target Juz 1-7)',
        kitabKuning: 'Fathul Qorib, Jurumiyah & Ta\'lim Muta\'allim',
        disciplinePoints: 100,
        photoUrl:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuC2MP9y7ydlW01jCTt0_aV4Wd0NPmgS5swcvmzvJaIMtEtY4es_rh0ow9V3l3apW3Fu2mDiG9_4pHjfhdO9pgUIqGTxT1RcpuIBmVEy8VyHIboIS28w6VWnlkklMFBgLuqvqKX8sXqT2KmAYS11pCp5hO0Gb1R90Ja2ThrwPqcAX7m05_1QEQXAFTBckySofTq8UIU07B371PpVx7g6C1daKED5ao17dIeXaSORBm6t',
        akreditasi: 'Akreditasi A',
        lastReportScore: 89.4,
        lastReportRank: 3,
        diniyahClass: 'Kelas 2 Ulya',
        diniyahTeacher: 'K.H. Khoirul Anam, Lc',
        diniyahScore: 88.5,
        diniyahRank: 2,
        formalAttendanceRate: '98.2%',
        formalHadir: 110,
        formalIzin: 2,
        formalSakit: 1,
        formalAlpa: 1,
        diniyahAttendanceRate: '99.1%',
        diniyahHadir: 115,
        diniyahIzin: 1,
        diniyahSakit: 1,
        diniyahAlpa: 1,
        pesantrenProgram: 'KUBAR',
        pesantrenProgramTitle: 'Program KUBAR (Kulliyatul Mu\'allimin Al-Islamiyyah)',
        pesantrenProgramDesc: 'Program Unggulan Akselerasi Kitab Kuning & Dirasah Islamiyyah PPMU Panyeppen',
        pesantrenProgramLevel: 'Tingkat Wustha - Marhalah 2',
        pesantrenProgramPembina: 'K.H. Moh. Muddatstsir Badruddin & Tim Asatidz Kubar',
        pesantrenProgramStatus: 'Aktif & Berjalan Lancar',
        asramaName: 'Asrama Al-Ghazali (Komp. Asrama Putra Induk)',
        asramaRoom: 'Kamar G-07 (Lantai 2 - Sisi Timur)',
        asramaMusyrif: 'Ust. M. Ridwan',
        asramaRois: 'Ahmad Fauzi (Santri Senior)',
        asramaAttendanceRate: '99.0%',
        asramaHadir: 118,
        asramaIzin: 1,
        asramaSakit: 1,
        asramaAlpa: 1,
        ubudiyahAttendanceRate: '98.5%',
        ubudiyahHadir: 295,
        ubudiyahIzin: 3,
        ubudiyahSakit: 2,
        ubudiyahAlpa: 1,
        extraActivities: [
          ExtraActivityModel(
            name: 'Musabaqah Qira\'atil Kutub (MQK)',
            category: 'Keagamaan & Kitab',
            mentor: 'Ust. Hasan Basri, S.Pd.I',
            schedule: 'Selasa & Kamis (16.00 WIB)',
            grade: 'Nilai A (Sangat Baik)',
            status: 'Sangat Aktif',
            description:
                'Pendalaman kaidah I\'rab, makna pegon, dan sorogan kitab Fathul Qorib.',
            icon: Icons.menu_book_rounded,
          ),
          ExtraActivityModel(
            name: 'Hadrah Al-Banjari Syauqul Habib',
            category: 'Seni Islam',
            mentor: 'Ust. Fathur Rozak',
            schedule: 'Malam Jumat (20.00 WIB)',
            grade: 'Nilai A (Sangat Baik)',
            status: 'Aktif (Vokalis & Terbang)',
            description:
                'Pelatihan qasidah pujian nabawiyyah dan syi\'ir khas pesantren.',
            icon: Icons.music_note_rounded,
          ),
          ExtraActivityModel(
            name: 'Pramuka Gugus Depan PPMU',
            category: 'Kepanduan',
            mentor: 'Kak Rusdiansyah',
            schedule: 'Ahad Pagi (06.30 WIB)',
            grade: 'Nilai A (Sangat Baik)',
            status: 'Aktif (Dewan Pasukan)',
            description:
                'Kedisiplinan baris-berbaris santri, tali-temali, dan kepemimpinan.',
            icon: Icons.explore_rounded,
          ),
        ],
      ),
      const SantriModel(
        id: 'siti',
        name: 'Siti Aisyah Nur Hafizah',
        nickname: 'Aisyah',
        nis: '1444028472',
        nisn: '0091827411',
        grade: 'Kelas VIII-B (MTs)',
        school: 'Madrasah Tsanawiyah PP. Miftahul Ulum Putri',
        dorm: 'Asrama Khadijah • Kamar 04',
        statusKbm: 'Di Asrama Khadijah',
        balance: 520000,
        birthDate: '14 Mei 2018',
        origin: 'Tonjung, Bangkalan, Madura',
        joinedDate: 'Juli 2023',
        teacher: 'Ustdzh. Siti Maryam, S.Pd',
        warden: 'Ustdzh. Lailatul Badriyah',
        tahfidzProgress: '4 Juz Mutqin',
        kitabKuning: 'Al-Ajrumiyyah & Safinatun Najah',
        disciplinePoints: 100,
        photoUrl:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuBEV9WuWBnAyzQrVack7mVeKskr96ZskUViDNStA0rn27dJ2-Dl_bEMqe_hYiDqXP1KFSEZJxw0pZ5FM9tzmdhY1V3e9aE8D9ZrfTyAjqe4yaT5lKghTbnO5-3ESdv2ymzFqx7kyF2jcBSgB54eq9PgaItGvn-L5PtxtXl5GmD9_s4uPO3kc8xzRfGgQwMduicFG3-V0AaH7Rtb3eSqkQmgg0r4roGGbo8eoRAAZE4i',
        akreditasi: 'Akreditasi A',
        lastReportScore: 92.1,
        lastReportRank: 1,
        diniyahClass: 'Kelas 1 Wustho',
        diniyahTeacher: 'Ustdzh. Halimatus Sa\'diyah',
        diniyahScore: 91.0,
        diniyahRank: 1,
        formalAttendanceRate: '99.1%',
        formalHadir: 112,
        formalIzin: 1,
        formalSakit: 0,
        formalAlpa: 1,
        diniyahAttendanceRate: '99.1%',
        diniyahHadir: 116,
        diniyahIzin: 1,
        diniyahSakit: 0,
        diniyahAlpa: 0,
        pesantrenProgram: 'TIBYAN',
        pesantrenProgramTitle: 'Program TIBYAN (Metode Cepat Tartil & Baca Kitab Lil Banat)',
        pesantrenProgramDesc: 'Program Bimbingan Intensif Tartil Qur\'an & Nadhom Kitab Putri PPMU',
        pesantrenProgramLevel: 'Marhalah Tsaniyah (Tingkat 2)',
        pesantrenProgramPembina: 'Nyai Hj. Nadhifah & Tim Asatidzah Tibyan Putri',
        pesantrenProgramStatus: 'Aktif & Berjalan Lancar',
        asramaName: 'Asrama Az-Zahra (Komp. Asrama Putri PPMU)',
        asramaRoom: 'Kamar Z-03 (Lantai 1 - Blok Barat)',
        asramaMusyrif: 'Ustdzh. Siti Halimatus Sa\'diyah',
        asramaRois: 'Nurul Jannah (Ketua Kamar)',
        asramaAttendanceRate: '99.2%',
        asramaHadir: 120,
        asramaIzin: 1,
        asramaSakit: 0,
        asramaAlpa: 0,
        ubudiyahAttendanceRate: '99.0%',
        ubudiyahHadir: 300,
        ubudiyahIzin: 2,
        ubudiyahSakit: 1,
        ubudiyahAlpa: 0,
        extraActivities: [
          ExtraActivityModel(
            name: 'Seni Tilawatil Qur\'an & Tartil',
            category: 'Seni Al-Qur\'an',
            mentor: 'Ustdzh. Nurul Hidayah',
            schedule: 'Senin & Rabu (16.00 WIB)',
            grade: 'Nilai A (Mumtaz)',
            status: 'Sangat Aktif',
            description:
                'Penguasaan makharijul huruf, hukum tajwid, dan nagham Bayyati.',
            icon: Icons.record_voice_over_rounded,
          ),
          ExtraActivityModel(
            name: 'Seni Kaligrafi Islami (Khat)',
            category: 'Seni Rupa Islam',
            mentor: 'Ust. Ahmad Shodiq',
            schedule: 'Sabtu Siang (13.30 WIB)',
            grade: 'Nilai A (Mumtaz)',
            status: 'Aktif',
            description:
                'Kaidah penulisan huruf hijaiyah khat Naskhi dan Riq\'ah.',
            icon: Icons.brush_rounded,
          ),
          ExtraActivityModel(
            name: 'Keterampilan Keputrian & Busana',
            category: 'Keterampilan Hidup',
            mentor: 'Ustdzh. Fatimah Zahra',
            schedule: 'Ahad Pagi (08.00 WIB)',
            grade: 'Nilai A (Mumtaz)',
            status: 'Aktif',
            description:
                'Praktek menjahit busana syar\'i santri dan kerajinan tangan.',
            icon: Icons.checkroom_rounded,
          ),
        ],
      ),
    ];

    _transactions = [
      // Daffa's transactions
      const TransactionModel(
        id: 'topup-8842',
        referenceNo: '#TOPUP-PPMU-20241024-8842',
        title: 'Top-Up Saldo KTS Smart Pay',
        category: 'Uang Saku Santri',
        amount: 100000,
        date: '24 Okt 2024, 10:42 WIB',
        type: TransactionType.topUp,
        status: TransactionStatus.success,
        santriId: 'daffa',
        bankName: 'Transfer Bank Syariah Indonesia (BSI)',
        bankAccount: '7123-4567-89',
        accountHolder: 'Biro Keuangan PP. Miftahul Ulum',
        verifierName: 'Ust. Ahmad Fauzi (Kasir PPMU)',
        note: 'Pencocokan mutasi giro terkonfirmasi valid & saldo masuk otomatis.',
      ),
      const TransactionModel(
        id: 'trx-101',
        referenceNo: '#TRX-KTN-9912',
        title: 'Kantin Utama Asrama - Nasi & Ayam Bakar',
        category: 'Kantin Santri',
        amount: 15000,
        date: '24 Okt 2024, 12:30 WIB',
        type: TransactionType.expense,
        status: TransactionStatus.success,
        santriId: 'daffa',
        note: 'Pembayaran jajan santri via tap kartu KTS Smart Pay',
      ),
      const TransactionModel(
        id: 'trx-102',
        referenceNo: '#TRX-KOP-8819',
        title: 'Koperasi PPMU - Kitab Fathul Qorib & ATK',
        category: 'Koperasi Santri',
        amount: 32000,
        date: '23 Okt 2024, 16:45 WIB',
        type: TransactionType.expense,
        status: TransactionStatus.success,
        santriId: 'daffa',
        note: 'Pembelian kitab kurikulum diniyah & alat tulis',
      ),
      const TransactionModel(
        id: 'trx-103',
        referenceNo: '#TRX-LND-7711',
        title: 'Laundry Kilat Asrama - Cuci & Setrika 4 Kg',
        category: 'Laundry Asrama',
        amount: 20000,
        date: '22 Okt 2024, 09:15 WIB',
        type: TransactionType.expense,
        status: TransactionStatus.success,
        santriId: 'daffa',
        note: 'Layanan cuci wangi dan setrika rapi asrama santri',
      ),
      const TransactionModel(
        id: 'trx-104',
        referenceNo: '#TRX-KTN-9915',
        title: 'Kantin Barokah - Susu Kurma & Roti Sisir',
        category: 'Kantin Santri',
        amount: 12000,
        date: '21 Okt 2024, 19:40 WIB',
        type: TransactionType.expense,
        status: TransactionStatus.success,
        santriId: 'daffa',
        note: 'Jajan malam santri kantin blok barat',
      ),
      const TransactionModel(
        id: 'trx-105',
        referenceNo: '#TRX-KOP-8822',
        title: 'Koperasi PPMU - Sabun Mandi, Sikat & Pasta Gigi',
        category: 'Koperasi Santri',
        amount: 18000,
        date: '20 Okt 2024, 15:20 WIB',
        type: TransactionType.expense,
        status: TransactionStatus.success,
        santriId: 'daffa',
        note: 'Perlengkapan mandi & kebersihan asrama santri',
      ),
      const TransactionModel(
        id: 'trx-106',
        referenceNo: '#TRX-LND-7715',
        title: 'Laundry Mandiri - Seragam Putih Abu & Gamis',
        category: 'Laundry Asrama',
        amount: 16000,
        date: '18 Okt 2024, 10:00 WIB',
        type: TransactionType.expense,
        status: TransactionStatus.success,
        santriId: 'daffa',
        note: 'Layanan cuci pakaian harian santri',
      ),
      const TransactionModel(
        id: 'topup-pending-daffa',
        referenceNo: '#TOPUP-PPMU-202502-0981',
        title: 'Top-Up Saldo KTS Smart Pay',
        category: 'Uang Saku Santri',
        amount: 50000,
        date: 'Hari ini, 08:15 WIB',
        type: TransactionType.topUp,
        status: TransactionStatus.pending,
        santriId: 'daffa',
        bankName: 'Transfer Bank Syariah Indonesia (BSI)',
        bankAccount: '7123-4567-89',
        accountHolder: 'Biro Keuangan PP. Miftahul Ulum',
        verifierName: 'Antrean Verifikasi Kasir PPMU',
        note: 'Bukti transfer tersimpan. Menunggu pencocokan mutasi kasir Biro Keuangan PPMU.',
      ),
      const TransactionModel(
        id: 'bill-trx-jan-2025',
        referenceNo: '#INV-PPMU-202501-0811',
        title: 'Tagihan Syahriah & SPP Januari 2025',
        category: 'Tagihan SPP & Syahriah',
        amount: 650000,
        date: '05 Jan 2025, 09:20 WIB',
        type: TransactionType.billPayment,
        status: TransactionStatus.success,
        santriId: 'daffa',
        bankName: 'Transfer Bank Syariah Indonesia (BSI)',
        bankAccount: '7123-4567-89',
        accountHolder: 'Biro Keuangan PP. Miftahul Ulum',
        verifierName: 'Ust. Ahmad Fauzi (Kasir PPMU)',
        note: 'Pembayaran lunas terverifikasi oleh Kasir Biro Keuangan PPMU.',
      ),

      // Siti's transactions
      const TransactionModel(
        id: 'bill-pending-siti',
        referenceNo: '#INV-PPMU-202503-0312',
        title: 'Tagihan Syahriah & MTs Maret 2025',
        category: 'Tagihan SPP & Syahriah',
        amount: 600000,
        date: 'Kemarin, 14:20 WIB',
        type: TransactionType.billPayment,
        status: TransactionStatus.pending,
        santriId: 'siti',
        bankName: 'Transfer Bank Mandiri Syariah',
        bankAccount: '144-00-9821-4321',
        accountHolder: 'Biro Keuangan PP. Miftahul Ulum Putri',
        verifierName: 'Antrean Verifikasi Kasir Putri',
        note: 'Bukti pembayaran terunggah. Menunggu verifikasi Biro Keuangan PPMU Putri.',
      ),
      const TransactionModel(
        id: 'topup-siti-1',
        referenceNo: '#TOPUP-PPMU-20241020-5512',
        title: 'Top-Up Saldo KTS Putri',
        category: 'Uang Saku Santri Putri',
        amount: 150000,
        date: '20 Okt 2024, 08:30 WIB',
        type: TransactionType.topUp,
        status: TransactionStatus.success,
        santriId: 'siti',
        bankName: 'Transfer Bank Mandiri Syariah',
        bankAccount: '144-00-9821-4321',
        accountHolder: 'Biro Keuangan PP. Miftahul Ulum Putri',
        verifierName: 'Ustdzh. Nurul (Kasir Keuangan Putri)',
        note: 'Top-up saldo uang saku santri putri via mobile banking.',
      ),
      const TransactionModel(
        id: 'trx-siti-101',
        referenceNo: '#TRX-KTN-5501',
        title: 'Kantin Putri Khadijah - Soto Ayam & Es Jeruk',
        category: 'Kantin Santri',
        amount: 14000,
        date: '24 Okt 2024, 12:15 WIB',
        type: TransactionType.expense,
        status: TransactionStatus.success,
        santriId: 'siti',
        note: 'Makan siang kantin asrama santri putri',
      ),
      const TransactionModel(
        id: 'trx-siti-102',
        referenceNo: '#TRX-KOP-5502',
        title: 'Koperasi Putri PPMU - Kitab Jurumiyyah & Binder',
        category: 'Koperasi Santri',
        amount: 25000,
        date: '23 Okt 2024, 16:30 WIB',
        type: TransactionType.expense,
        status: TransactionStatus.success,
        santriId: 'siti',
        note: 'Perlengkapan sekolah & madrasah tsanawiyah putri',
      ),
      const TransactionModel(
        id: 'trx-siti-103',
        referenceNo: '#TRX-LND-5503',
        title: 'Laundry Putri Syar\'i - Paket Mukena & Gamis',
        category: 'Laundry Asrama',
        amount: 18000,
        date: '22 Okt 2024, 10:10 WIB',
        type: TransactionType.expense,
        status: TransactionStatus.success,
        santriId: 'siti',
        note: 'Cuci setrika pakaian santri putri',
      ),
      const TransactionModel(
        id: 'trx-siti-104',
        referenceNo: '#TRX-KTN-5504',
        title: 'Kantin Putri Khadijah - Madu Herbal & Roti',
        category: 'Kantin Santri',
        amount: 12000,
        date: '21 Okt 2024, 15:00 WIB',
        type: TransactionType.expense,
        status: TransactionStatus.success,
        santriId: 'siti',
        note: 'Camilan dan vitamin sore santri putri',
      ),
      const TransactionModel(
        id: 'trx-siti-105',
        referenceNo: '#TRX-KOP-5505',
        title: 'Koperasi Putri PPMU - Perlengkapan Kamar & ATK',
        category: 'Koperasi Santri',
        amount: 15000,
        date: '19 Okt 2024, 14:20 WIB',
        type: TransactionType.expense,
        status: TransactionStatus.success,
        santriId: 'siti',
        note: 'Perlengkapan mandi santriwati',
      ),
      const TransactionModel(
        id: 'bill-trx-siti-feb',
        referenceNo: '#INV-PPMU-202502-1102',
        title: 'Tagihan Syahriah & MTs Februari 2025',
        category: 'Tagihan SPP & Syahriah',
        amount: 600000,
        date: '01 Feb 2025, 14:10 WIB',
        type: TransactionType.billPayment,
        status: TransactionStatus.success,
        santriId: 'siti',
        bankName: 'Transfer Bank Syariah Indonesia (BSI)',
        bankAccount: '7123-4567-89',
        accountHolder: 'Biro Keuangan PP. Miftahul Ulum Putri',
        verifierName: 'Ustdzh. Nurul (Kasir Keuangan Putri)',
        note: 'Pembayaran lunas terverifikasi oleh Kasir Biro Keuangan PPMU Putri.',
      ),
    ];

    _bills = [
      const BillModel(
        id: 'bill-feb-2025',
        invoiceNumber: '#INV-PPMU-202502-0941',
        title: 'Tagihan Syahriah & SPP Februari 2025',
        period: 'Februari 2025',
        totalAmount: 650000,
        isPaid: false,
        dueDate: '10 Februari 2025',
        santriId: 'daffa',
        items: [
          BillItem(title: 'Iuran Syahriah Pondok & Diniyah', amount: 250000),
          BillItem(title: 'SPP Madrasah Aliyah (KBM & Lab)', amount: 200000),
          BillItem(title: 'Fasilitas Makan & Kebersihan Asrama', amount: 200000),
        ],
      ),
      const BillModel(
        id: 'bill-jan-2025',
        invoiceNumber: '#INV-PPMU-202501-0811',
        title: 'Tagihan Syahriah & SPP Januari 2025',
        period: 'Januari 2025',
        totalAmount: 650000,
        isPaid: true,
        dueDate: '10 Januari 2025',
        paidDate: '05 Januari 2025, 09:20 WIB',
        santriId: 'daffa',
        items: [
          BillItem(title: 'Iuran Syahriah Pondok & Diniyah', amount: 250000),
          BillItem(title: 'SPP Madrasah Aliyah (KBM & Lab)', amount: 200000),
          BillItem(title: 'Fasilitas Makan & Kebersihan Asrama', amount: 200000),
        ],
      ),
      const BillModel(
        id: 'bill-siti-feb',
        invoiceNumber: '#INV-PPMU-202502-1102',
        title: 'Tagihan Syahriah & MTs Februari 2025',
        period: 'Februari 2025',
        totalAmount: 600000,
        isPaid: true,
        dueDate: '10 Februari 2025',
        paidDate: '01 Februari 2025, 14:10 WIB',
        santriId: 'siti',
        items: [
          BillItem(title: 'Iuran Syahriah Pondok Putri', amount: 250000),
          BillItem(title: 'SPP Madrasah Tsanawiyah Putri', amount: 150000),
          BillItem(title: 'Asrama Khadijah & Konsumsi', amount: 200000),
        ],
      ),
    ];

    _announcements = [
      const AnnouncementModel(
        id: 1,
        badge: 'PENTING',
        badgeColor: Color(0xFFF43F5E),
        badgeTextColor: Colors.white,
        title: 'Imtihan & Khotmil Qur\'an Akhirussanah 1445 H',
        description:
            'Wisuda santri tahfidz dan pembagian rapor semester genap Pondok Pesantren Miftahul Ulum Panyeppen.',
        dateOrTime: '20 - 24 Ramadhan',
        locationOrCode: 'Auditorium Utama PPMU',
        actionLabel: 'Detail Agenda',
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF02241B), Color(0xFF064E3B), Color(0xFF0B5340)],
        ),
      ),
      const AnnouncementModel(
        id: 2,
        badge: 'INFORMASI',
        badgeColor: Color(0xFFF59E0B),
        badgeTextColor: Color(0xFF0F172A),
        title: 'Jadwal Libur & Sambangan Wali Santri',
        description:
            'Alur perizinan penjemputan santri & tata tertib sambangan menjelang libur hari raya Syawal.',
        dateOrTime: '08.00 - 16.00 WIB',
        locationOrCode: 'Edaran No. 114/PP/2024',
        actionLabel: 'Unduh Surat',
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF064E3B), Color(0xFF04392B), Color(0xFF1E3A2B)],
        ),
      ),
      const AnnouncementModel(
        id: 3,
        badge: 'AGENDA',
        badgeColor: Color(0xFFA855F7),
        badgeTextColor: Colors.white,
        title: 'Majelis Dzikir & Doa Bersama Pengasuh',
        description:
            'Kajian kitab dan munajat bersama jajaran Masyayikh & dewan asatidz bagi seluruh wali santri.',
        dateOrTime: 'Ahad Pahing (Pukul 07.30)',
        locationOrCode: 'Masjid Jami\' PPMU Putra',
        actionLabel: 'Konfirmasi Hadir',
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2E1065), Color(0xFF1E1B4B), Color(0xFF04392B)],
        ),
      ),
    ];
  }

  void selectSantri(int index) {
    if (index >= 0 && index < _santriList.length) {
      _selectedSantriIndex = index;
      notifyListeners();
    }
  }

  void toggleSaldoVisibility() {
    _isSaldoVisible = !_isSaldoVisible;
    notifyListeners();
  }

  void setNavIndex(int index) {
    _currentNavIndex = index;
    notifyListeners();
  }

  void setDailyLimit(int limit) {
    _dailyLimit = limit;
    notifyListeners();
  }

  void toggleBiometric(bool val) {
    _isBiometricEnabled = val;
    notifyListeners();
  }

  void toggleWaNotification(bool val) {
    _isWaNotificationEnabled = val;
    notifyListeners();
  }

  void updateWaliProfile({
    required String name,
    required String phone,
    required String relationship,
    required String address,
    required String city,
    required String occupation,
  }) {
    _wali = _wali.copyWith(
      name: name,
      phone: phone,
      relationship: relationship,
      address: address,
      city: city,
      occupation: occupation,
    );
    notifyListeners();
  }

  TransactionModel addTopUpTransaction({
    required int amount,
    required String santriId,
    required String bankName,
    required String bankAccount,
    required bool isSimulatedInstantSuccess,
    String? title,
    String? category,
    String? note,
  }) {
    final now = DateTime.now();
    final ref = '#TOPUP-PPMU-${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}-${now.minute}${now.second}';

    final trx = TransactionModel(
      id: 'topup-${now.millisecondsSinceEpoch}',
      referenceNo: ref,
      title: title ?? 'Top-Up Saldo KTS Smart Pay',
      category: category ?? 'Uang Saku Santri',
      amount: amount,
      date: '${now.day} Nov ${now.year}, ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} WIB',
      type: TransactionType.topUp,
      status: isSimulatedInstantSuccess
          ? TransactionStatus.success
          : TransactionStatus.pending,
      santriId: santriId,
      bankName: bankName,
      bankAccount: bankAccount,
      accountHolder: 'Biro Keuangan PP. Miftahul Ulum',
      verifierName: isSimulatedInstantSuccess
          ? 'Ust. Ahmad Fauzi (Kasir PPMU)'
          : null,
      note: note ??
          (isSimulatedInstantSuccess
              ? 'Pencocokan mutasi giro terkonfirmasi valid & saldo masuk otomatis.'
              : 'Bukti transfer terkirim. Menunggu verifikasi Biro Keuangan PPMU.'),
    );

    _transactions.insert(0, trx);

    if (isSimulatedInstantSuccess) {
      final sIdx = _santriList.indexWhere((s) => s.id == santriId);
      if (sIdx != -1) {
        _santriList[sIdx] = _santriList[sIdx].copyWith(
          balance: _santriList[sIdx].balance + amount,
        );
      }
    }

    notifyListeners();
    return trx;
  }

  TransactionModel? payBillWithDetails({
    required String billId,
    required String bankName,
    String? bankAccount,
  }) {
    final bIdx = _bills.indexWhere((b) => b.id == billId);
    if (bIdx != -1) {
      final now = DateTime.now();
      final bill = _bills[bIdx];
      final paidDateStr =
          '${now.day} Nov ${now.year}, ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} WIB';
      _bills[bIdx] = bill.copyWith(
        isPaid: true,
        paidDate: paidDateStr,
      );

      final trx = TransactionModel(
        id: 'pay-${now.millisecondsSinceEpoch}',
        referenceNo: bill.invoiceNumber,
        title: 'Pembayaran ${bill.title}',
        category: 'Tagihan SPP & Syahriah',
        amount: bill.totalAmount,
        date: paidDateStr,
        type: TransactionType.billPayment,
        status: TransactionStatus.success,
        santriId: bill.santriId,
        bankName: bankName,
        bankAccount: bankAccount ?? '7123-4567-89',
        accountHolder: 'Biro Keuangan PP. Miftahul Ulum',
        verifierName: 'Sistem Pembayaran Otomatis PPMU',
        note: 'Pembayaran ${bill.title} lunas terverifikasi secara resmi.',
      );

      _transactions.insert(0, trx);
      notifyListeners();
      return trx;
    }
    return null;
  }

  TransactionModel? submitBillPaymentPending({
    required String billId,
    required String bankName,
    String? bankAccount,
  }) {
    final bIdx = _bills.indexWhere((b) => b.id == billId);
    if (bIdx != -1) {
      final now = DateTime.now();
      final bill = _bills[bIdx];
      final submitDateStr =
          '${now.day} Nov ${now.year}, ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} WIB';

      _bills[bIdx] = bill.copyWith(
        isPaid: false,
        isPendingVerification: true,
      );

      final trx = TransactionModel(
        id: 'pay-pending-${now.millisecondsSinceEpoch}',
        referenceNo: bill.invoiceNumber,
        title: 'Pembayaran ${bill.title}',
        category: 'Tagihan SPP & Syahriah',
        amount: bill.totalAmount,
        date: submitDateStr,
        type: TransactionType.billPayment,
        status: TransactionStatus.pending,
        santriId: bill.santriId,
        bankName: bankName,
        bankAccount: bankAccount ?? '7123-4567-89',
        accountHolder: 'Biro Keuangan PP. Miftahul Ulum',
        verifierName: 'Antrean Verifikasi Kasir PPMU',
        note:
            'Bukti transfer terunggah. Menunggu pencocokan mutasi rekening kasir PPMU.',
      );

      _transactions.insert(0, trx);
      notifyListeners();
      return trx;
    }
    return null;
  }

  void verifyBillPayment(String billId) {
    final bIdx = _bills.indexWhere((b) => b.id == billId);
    if (bIdx != -1) {
      final now = DateTime.now();
      final bill = _bills[bIdx];
      final paidDateStr =
          '${now.day} Nov ${now.year}, ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} WIB';

      _bills[bIdx] = bill.copyWith(
        isPaid: true,
        isPendingVerification: false,
        paidDate: paidDateStr,
      );

      // Update existing pending transaction if exists
      final tIdx = _transactions.indexWhere((t) =>
          t.referenceNo == bill.invoiceNumber &&
          t.status == TransactionStatus.pending);
      if (tIdx != -1) {
        _transactions[tIdx] = TransactionModel(
          id: _transactions[tIdx].id,
          referenceNo: bill.invoiceNumber,
          title: 'Pembayaran ${bill.title}',
          category: 'Tagihan SPP & Syahriah',
          amount: bill.totalAmount,
          date: paidDateStr,
          type: TransactionType.billPayment,
          status: TransactionStatus.success,
          santriId: bill.santriId,
          bankName: _transactions[tIdx].bankName,
          bankAccount: _transactions[tIdx].bankAccount,
          accountHolder: _transactions[tIdx].accountHolder,
          verifierName: 'Ust. Ahmad Fauzi (Kasir PPMU)',
          note: 'Pembayaran ${bill.title} lunas terverifikasi secara resmi.',
        );
      }
      notifyListeners();
    }
  }

  void resetBillsForDemo() {
    _bills = [
      const BillModel(
        id: 'bill-feb-2025',
        invoiceNumber: '#INV-PPMU-202502-0941',
        title: 'Tagihan Syahriah & SPP Februari 2025',
        period: 'Februari 2025',
        totalAmount: 650000,
        isPaid: false,
        dueDate: '10 Februari 2025',
        santriId: 'daffa',
        items: [
          BillItem(title: 'Iuran Syahriah Pondok & Diniyah', amount: 250000),
          BillItem(title: 'SPP Madrasah Aliyah (KBM & Lab)', amount: 200000),
          BillItem(title: 'Fasilitas Makan & Kebersihan Asrama', amount: 200000),
        ],
      ),
      const BillModel(
        id: 'bill-jan-2025',
        invoiceNumber: '#INV-PPMU-202501-0811',
        title: 'Tagihan Syahriah & SPP Januari 2025',
        period: 'Januari 2025',
        totalAmount: 650000,
        isPaid: true,
        dueDate: '10 Januari 2025',
        paidDate: '05 Januari 2025, 09:20 WIB',
        santriId: 'daffa',
        items: [
          BillItem(title: 'Iuran Syahriah Pondok & Diniyah', amount: 250000),
          BillItem(title: 'SPP Madrasah Aliyah (KBM & Lab)', amount: 200000),
          BillItem(title: 'Fasilitas Makan & Kebersihan Asrama', amount: 200000),
        ],
      ),
      const BillModel(
        id: 'bill-siti-feb',
        invoiceNumber: '#INV-PPMU-202502-1102',
        title: 'Tagihan Syahriah & MTs Februari 2025',
        period: 'Februari 2025',
        totalAmount: 600000,
        isPaid: true,
        dueDate: '10 Februari 2025',
        paidDate: '01 Februari 2025, 14:10 WIB',
        santriId: 'siti',
        items: [
          BillItem(title: 'Iuran Syahriah Pondok Putri', amount: 250000),
          BillItem(title: 'SPP Madrasah Tsanawiyah Putri', amount: 150000),
          BillItem(title: 'Asrama Khadijah & Konsumsi', amount: 200000),
        ],
      ),
    ];
    notifyListeners();
  }

  void payBill(String billId) {
    payBillWithDetails(
      billId: billId,
      bankName: 'Virtual Account PPMU',
    );
  }

  void login(String identifier, String password) {
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    _currentNavIndex = 0;
    notifyListeners();
  }
}
