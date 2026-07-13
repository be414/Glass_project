class AppUser {
  final String fullName;
  final String email;
  final String phone;

  const AppUser({
    required this.fullName,
    required this.email,
    this.phone = '',
  });

  AppUser copyWith({String? fullName, String? email, String? phone}) {
    return AppUser(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
    );
  }
}
