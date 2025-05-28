import 'dart:convert';

class RegisterData {
  final String fullname;
  final String email;
  final String password;
  final String phone;
  final String invite_code;

  RegisterData({
    required this.fullname,
    required this.email,
    required this.password,
    required this.phone,
    this.invite_code = '',
  });

  RegisterData copyWith({
    String? fullname,
    String? email,
    String? password,
    String? phone,
    String? invite_code,
  }) {
    return RegisterData(
      fullname: fullname ?? this.fullname,
      email: email ?? this.email,
      password: password ?? this.password,
      phone: phone ?? this.phone,
      invite_code: invite_code ?? this.invite_code
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fullname': fullname,
      'email': email,
      'password': password,
      'phone': phone,
      'invite_code': invite_code
    };
  }

  factory RegisterData.fromMap(Map<String, dynamic> map) {
    return RegisterData(
      fullname: map['fullname'] as String,
      email: map['email'] as String,
      password: map['password'] as String,
      phone: map['phone'] as String,
      invite_code: map['invite_code'] as String
    );
  }

  String toJson() => json.encode(toMap());

  factory RegisterData.fromJson(String source) =>
      RegisterData.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'RegisterData(fullname: $fullname, email: $email, password: $password, phone: $phone, invite_code: $invite_code)';
  }

  @override
  bool operator ==(covariant RegisterData other) {
    if (identical(this, other)) return true;

    return other.fullname == fullname &&
        other.email == email &&
        other.password == password &&
        other.phone == phone &&
        other.invite_code == invite_code;
  }

  @override
  int get hashCode {
    return fullname.hashCode ^
    email.hashCode ^
    password.hashCode ^
    phone.hashCode ^
    invite_code.hashCode;
  }
}
