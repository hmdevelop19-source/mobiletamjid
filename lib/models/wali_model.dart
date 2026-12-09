class WaliModel {
  final String name;
  final String nik;
  final String phone;
  final String role;
  final String relationship;
  final String address;
  final String city;
  final String occupation;
  final String connectedSince;
  final String photoUrl;
  final bool isVerified;

  const WaliModel({
    required this.name,
    required this.nik,
    required this.phone,
    required this.role,
    required this.relationship,
    required this.address,
    required this.city,
    required this.occupation,
    required this.connectedSince,
    required this.photoUrl,
    required this.isVerified,
  });

  WaliModel copyWith({
    String? name,
    String? phone,
    String? relationship,
    String? address,
    String? city,
    String? occupation,
    String? photoUrl,
  }) {
    return WaliModel(
      name: name ?? this.name,
      nik: nik,
      phone: phone ?? this.phone,
      role: role,
      relationship: relationship ?? this.relationship,
      address: address ?? this.address,
      city: city ?? this.city,
      occupation: occupation ?? this.occupation,
      connectedSince: connectedSince,
      photoUrl: photoUrl ?? this.photoUrl,
      isVerified: isVerified,
    );
  }
}
