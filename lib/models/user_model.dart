// lib/models/user_model.dart

class UserModel {
  final String id;
  final String email;
  final String? name;
  final String? phone;
  final String? university;
  final String? degree;
  final String? department;
  final String? semester;
  final String? cgpa;
  final String? linkedin;
  final String? github;
  final String? avatarUrl;

  UserModel({
    required this.id,
    required this.email,
    this.name,
    this.phone,
    this.university,
    this.degree,
    this.department,
    this.semester,
    this.cgpa,
    this.linkedin,
    this.github,
    this.avatarUrl,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id:          map['id'] ?? '',
      email:       map['email'] ?? '',
      name:        map['name'],
      phone:       map['phone'],
      university:  map['university'],
      degree:      map['degree'],
      department:  map['department'],
      semester:    map['semester'],
      cgpa:        map['cgpa'],
      linkedin:    map['linkedin'],
      github:      map['github'],
      avatarUrl:   map['avatar_url'],
    );
  }

  // Profile completion % — used in dashboard/drawer
  double get completionPercent {
    final fields = [name, phone, university, degree, department, semester, cgpa, linkedin, github];
    final filled = fields.where((f) => f != null && f.trim().isNotEmpty).length;
    return filled / fields.length;
  }
}