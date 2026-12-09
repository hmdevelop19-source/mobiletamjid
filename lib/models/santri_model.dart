import 'package:flutter/material.dart';

class ExtraActivityModel {
  final String name;
  final String category;
  final String mentor;
  final String schedule;
  final String grade;
  final String status;
  final String description;
  final IconData icon;

  const ExtraActivityModel({
    required this.name,
    required this.category,
    required this.mentor,
    required this.schedule,
    required this.grade,
    required this.status,
    required this.description,
    this.icon = Icons.star_rounded,
  });
}

class SantriModel {
  final String id;
  final String name;
  final String nickname;
  final String nis;
  final String nisn;
  final String grade;
  final String school;
  final String dorm;
  final String statusKbm;
  final int balance;
  final String birthDate;
  final String origin;
  final String joinedDate;
  final String teacher; // Wali Kelas Formal
  final String warden;
  final String tahfidzProgress;
  final String kitabKuning;
  final int disciplinePoints;
  final String photoUrl;
  final String akreditasi;
  final double lastReportScore;
  final int lastReportRank;
  final String diniyahClass;
  final String diniyahTeacher; // Wali Kelas / Ustadz Diniyah
  final double diniyahScore;
  final int diniyahRank;
  final String formalAttendanceRate;
  final int formalHadir;
  final int formalIzin;
  final int formalSakit;
  final int formalAlpa;
  final String diniyahAttendanceRate;
  final int diniyahHadir;
  final int diniyahIzin;
  final int diniyahSakit;
  final int diniyahAlpa;
  final List<ExtraActivityModel> extraActivities;
  // Field Kepesantrenan & Keasramaan
  final String pesantrenProgram; // 'KUBAR' atau 'TIBYAN'
  final String pesantrenProgramTitle;
  final String pesantrenProgramDesc;
  final String pesantrenProgramLevel;
  final String pesantrenProgramPembina;
  final String pesantrenProgramStatus;
  final String asramaName;
  final String asramaRoom;
  final String asramaMusyrif;
  final String asramaRois;
  final String asramaAttendanceRate;
  final int asramaHadir;
  final int asramaIzin;
  final int asramaSakit;
  final int asramaAlpa;
  final String ubudiyahAttendanceRate;
  final int ubudiyahHadir;
  final int ubudiyahIzin;
  final int ubudiyahSakit;
  final int ubudiyahAlpa;

  const SantriModel({
    required this.id,
    required this.name,
    required this.nickname,
    required this.nis,
    required this.nisn,
    required this.grade,
    required this.school,
    required this.dorm,
    required this.statusKbm,
    required this.balance,
    required this.birthDate,
    required this.origin,
    required this.joinedDate,
    required this.teacher,
    required this.warden,
    required this.tahfidzProgress,
    required this.kitabKuning,
    required this.disciplinePoints,
    required this.photoUrl,
    required this.akreditasi,
    required this.lastReportScore,
    required this.lastReportRank,
    required this.diniyahClass,
    this.diniyahTeacher = 'K.H. Khoirul Anam, Lc',
    this.diniyahScore = 88.5,
    this.diniyahRank = 2,
    this.formalAttendanceRate = '98.2%',
    this.formalHadir = 110,
    this.formalIzin = 2,
    this.formalSakit = 1,
    this.formalAlpa = 1,
    this.diniyahAttendanceRate = '99.1%',
    this.diniyahHadir = 115,
    this.diniyahIzin = 1,
    this.diniyahSakit = 1,
    this.diniyahAlpa = 1,
    this.extraActivities = const [],
    this.pesantrenProgram = 'KUBAR',
    this.pesantrenProgramTitle = 'Program KUBAR (Kulliyatul Mu\'allimin Al-Islamiyyah)',
    this.pesantrenProgramDesc = 'Akselerasi Penguasaan Kitab Kuning & Dirasah Islamiyyah PPMU Panyeppen',
    this.pesantrenProgramLevel = 'Tingkat Wustha - Marhalah 2',
    this.pesantrenProgramPembina = 'K.H. Moh. Muddatstsir Badruddin & Tim Asatidz Kubar',
    this.pesantrenProgramStatus = 'Aktif & Berjalan Lancar',
    this.asramaName = 'Asrama Al-Ghazali (Komp. Asrama Putra Induk)',
    this.asramaRoom = 'Kamar G-07 (Lantai 2 - Sisi Timur)',
    this.asramaMusyrif = 'Ust. M. Ridwan',
    this.asramaRois = 'Ahmad Fauzi (Santri Senior)',
    this.asramaAttendanceRate = '99.0%',
    this.asramaHadir = 118,
    this.asramaIzin = 1,
    this.asramaSakit = 1,
    this.asramaAlpa = 1,
    this.ubudiyahAttendanceRate = '98.5%',
    this.ubudiyahHadir = 295,
    this.ubudiyahIzin = 3,
    this.ubudiyahSakit = 2,
    this.ubudiyahAlpa = 1,
  });

  SantriModel copyWith({
    int? balance,
    int? disciplinePoints,
    String? statusKbm,
    String? teacher,
    String? diniyahTeacher,
    double? lastReportScore,
    int? lastReportRank,
    double? diniyahScore,
    int? diniyahRank,
    List<ExtraActivityModel>? extraActivities,
    String? pesantrenProgram,
    String? asramaName,
    String? asramaRoom,
    String? asramaMusyrif,
    String? asramaRois,
  }) {
    return SantriModel(
      id: id,
      name: name,
      nickname: nickname,
      nis: nis,
      nisn: nisn,
      grade: grade,
      school: school,
      dorm: dorm,
      statusKbm: statusKbm ?? this.statusKbm,
      balance: balance ?? this.balance,
      birthDate: birthDate,
      origin: origin,
      joinedDate: joinedDate,
      teacher: teacher ?? this.teacher,
      warden: warden,
      tahfidzProgress: tahfidzProgress,
      kitabKuning: kitabKuning,
      disciplinePoints: disciplinePoints ?? this.disciplinePoints,
      photoUrl: photoUrl,
      akreditasi: akreditasi,
      lastReportScore: lastReportScore ?? this.lastReportScore,
      lastReportRank: lastReportRank ?? this.lastReportRank,
      diniyahClass: diniyahClass,
      diniyahTeacher: diniyahTeacher ?? this.diniyahTeacher,
      diniyahScore: diniyahScore ?? this.diniyahScore,
      diniyahRank: diniyahRank ?? this.diniyahRank,
      formalAttendanceRate: formalAttendanceRate,
      formalHadir: formalHadir,
      formalIzin: formalIzin,
      formalSakit: formalSakit,
      formalAlpa: formalAlpa,
      diniyahAttendanceRate: diniyahAttendanceRate,
      diniyahHadir: diniyahHadir,
      diniyahIzin: diniyahIzin,
      diniyahSakit: diniyahSakit,
      diniyahAlpa: diniyahAlpa,
      extraActivities: extraActivities ?? this.extraActivities,
      pesantrenProgram: pesantrenProgram ?? this.pesantrenProgram,
      pesantrenProgramTitle: pesantrenProgramTitle,
      pesantrenProgramDesc: pesantrenProgramDesc,
      pesantrenProgramLevel: pesantrenProgramLevel,
      pesantrenProgramPembina: pesantrenProgramPembina,
      pesantrenProgramStatus: pesantrenProgramStatus,
      asramaName: asramaName ?? this.asramaName,
      asramaRoom: asramaRoom ?? this.asramaRoom,
      asramaMusyrif: asramaMusyrif ?? this.asramaMusyrif,
      asramaRois: asramaRois ?? this.asramaRois,
      asramaAttendanceRate: asramaAttendanceRate,
      asramaHadir: asramaHadir,
      asramaIzin: asramaIzin,
      asramaSakit: asramaSakit,
      asramaAlpa: asramaAlpa,
      ubudiyahAttendanceRate: ubudiyahAttendanceRate,
      ubudiyahHadir: ubudiyahHadir,
      ubudiyahIzin: ubudiyahIzin,
      ubudiyahSakit: ubudiyahSakit,
      ubudiyahAlpa: ubudiyahAlpa,
    );
  }
}
