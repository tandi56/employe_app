class EmployeeModel {
  final int nik;
  final String firstName;
  final String lastName;
  final String alamat;
  final bool aktif;

  EmployeeModel({
    required this.nik,
    required this.firstName,
    required this.lastName,
    required this.alamat,
    required this.aktif,
  });

  factory EmployeeModel.fromJson(Map<String, dynamic> json) {
    return EmployeeModel(
      nik: json['nik'] ?? 0,

      firstName: json['first_name']?.toString() ?? "",

      lastName: json['last_name']?.toString() ?? "",

      alamat: json['alamat']?.toString() ?? "",

      aktif: json['aktif'] ?? false,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "nik": nik,
      "first_name": firstName,
      "last_name": lastName,
      "alamat": alamat,
      "aktif": aktif,
    };
  }
}
