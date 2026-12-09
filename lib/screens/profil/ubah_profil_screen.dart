import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../state/app_state.dart';
import '../../widgets/app_top_bar.dart';

class UbahProfilScreen extends StatefulWidget {
  const UbahProfilScreen({super.key});

  @override
  State<UbahProfilScreen> createState() => _UbahProfilScreenState();
}

class _UbahProfilScreenState extends State<UbahProfilScreen> {
  final appState = AppState();

  late TextEditingController _namaController;
  late TextEditingController _nikController;
  late TextEditingController _waController;
  late TextEditingController _relationshipController;
  late TextEditingController _pekerjaanController;
  late TextEditingController _alamatController;
  late TextEditingController _kotaController;

  @override
  void initState() {
    super.initState();
    final wali = appState.wali;
    _namaController = TextEditingController(text: wali.name);
    _nikController = TextEditingController(text: wali.nik);
    _waController = TextEditingController(text: wali.phone);
    _relationshipController = TextEditingController(text: wali.relationship);
    _pekerjaanController = TextEditingController(text: wali.occupation);
    _alamatController = TextEditingController(text: wali.address);
    _kotaController = TextEditingController(text: wali.city);
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nikController.dispose();
    _waController.dispose();
    _relationshipController.dispose();
    _pekerjaanController.dispose();
    _alamatController.dispose();
    _kotaController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    appState.updateWaliProfile(
      name: _namaController.text,
      phone: _waController.text,
      relationship: _relationshipController.text,
      address: _alamatController.text,
      city: _kotaController.text,
      occupation: _pekerjaanController.text,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Perubahan data profil wali berhasil disimpan.'),
        backgroundColor: AppColors.primary,
        duration: Duration(seconds: 2),
      ),
    );

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(
        title: 'Profil Wali',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sub Header Bar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ubah Profil Wali',
                      style: GoogleFonts.newsreader(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      'Data Administrasi Wali Santri',
                      style: GoogleFonts.manrope(
                        fontSize: 11,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: _saveProfile,
                  icon: const Icon(Icons.check_rounded, size: 16),
                  label: const Text('Simpan'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 8),
                    textStyle: GoogleFonts.manrope(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Foto Profil Box
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Center(
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          width: 88,
                          height: 88,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.primary,
                              width: 3,
                            ),
                          ),
                          child: ClipOval(
                            child: Image.network(
                              appState.wali.photoUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (ctx, err, stack) =>
                                  Container(color: Colors.grey),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.photo_camera_rounded,
                            size: 16,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Bpk. ${appState.wali.name}',
                      style: GoogleFonts.manrope(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Format JPG/PNG maks 2MB. Foto formal dan sopan.',
                      style: GoogleFonts.manrope(
                        fontSize: 10.5,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Formulir Data Pribadi
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.badge_outlined,
                          size: 18, color: AppColors.primary),
                      const SizedBox(width: 8),
                      Text(
                        'Data Pribadi (KTP)',
                        style: GoogleFonts.manrope(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Nama Lengkap
                  _buildLabel('Nama Lengkap (Sesuai KTP)'),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _namaController,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.person_outline_rounded, size: 20),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // NIK (Readonly)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildLabel('NIK (Nomor Induk Kependudukan)'),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.primaryFixed,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'Terverifikasi',
                          style: GoogleFonts.manrope(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _nikController,
                    readOnly: true,
                    style: GoogleFonts.robotoMono(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                    ),
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.fingerprint_rounded, size: 20),
                      suffixIcon: Icon(Icons.lock_rounded, size: 16),
                      fillColor: Color(0xFFF1F5F9),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Nomor WhatsApp
                  _buildLabel('Nomor WhatsApp Aktif'),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _waController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.chat_outlined, size: 20),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Hubungan dengan Santri
                  _buildLabel('Hubungan dengan Santri'),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _relationshipController,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.family_restroom_rounded, size: 20),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Pekerjaan
                  _buildLabel('Pekerjaan / Profesi'),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _pekerjaanController,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.work_outline_rounded, size: 20),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Alamat
                  _buildLabel('Alamat Domisili'),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _alamatController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.location_on_outlined, size: 20),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Kota / Kabupaten
                  _buildLabel('Kota / Kabupaten & Provinsi'),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _kotaController,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.map_outlined, size: 20),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Simpan Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text('Simpan Perubahan Profil'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.manrope(
        fontSize: 11.5,
        fontWeight: FontWeight.w600,
        color: const Color(0xFF475569),
      ),
    );
  }
}
