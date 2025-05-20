import 'dart:convert';

class RegisterData {
  final String fullname;
  final String username;
  final String password;
  final String phone;
  final String code;

  RegisterData({
    required this.fullname,
    required this.username,
    required this.password,
    required this.phone,
    this.code = '',
  });

  RegisterData copyWith({
    String? fullname,
    String? username,
    String? password,
    String? phone,
    String? code,
  }) {
    return RegisterData(
      fullname: fullname ?? this.fullname,
      username: username ?? this.username,
      password: password ?? this.password,
      phone: phone ?? this.phone,
      code: code ?? this.code
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fullname': fullname,
      'username': username,
      'password': password,
      'phone': phone,
      'code': code
    };
  }

  factory RegisterData.fromMap(Map<String, dynamic> map) {
    return RegisterData(
      fullname: map['fullname'] as String,
      username: map['username'] as String,
      password: map['password'] as String,
      phone: map['phone'] as String,
      code: map['code'] as String
    );
  }

  String toJson() => json.encode(toMap());

  factory RegisterData.fromJson(String source) =>
      RegisterData.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'RegisterData(fullname: $fullname, username: $username, password: $password, phone: $phone, code: $code)';
  }

  @override
  bool operator ==(covariant RegisterData other) {
    if (identical(this, other)) return true;

    return other.fullname == fullname &&
        other.username == username &&
        other.password == password &&
        other.phone == phone &&
        other.code == code;
  }

  @override
  int get hashCode {
    return fullname.hashCode ^
    username.hashCode ^
    password.hashCode ^
    phone.hashCode ^
    code.hashCode;
  }
}
