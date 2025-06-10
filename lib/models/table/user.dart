import 'dart:convert';

class User {

  final int id;
  String email;
  String phone;
  int level;
  String? type;
  String fullname;
  String? nickname;
  String? avatar;
  String? investment_experience;
  String? education_level;
  String? archievement;
  String? introduction;
  String? id_card_image_front;
  String? id_card_image_back;
  int id_card_confirmed;
  int g_points;
  int total_followers;
  int total_followed;
  double avg_profit_loss;
  String avg_profit_loss_txt;
  int? is_login;


  User({
    required this.id,
    required this.email,
    required this.phone,
    required this.level,
    this.type,
    required this.fullname,
    this.nickname,
    this.avatar,
    this.investment_experience,
    this.education_level,
    this.archievement,
    this.introduction,
    this.id_card_image_front,
    this.id_card_image_back,
    required this.id_card_confirmed,
    required this.g_points,
    required this.total_followers,
    required this.total_followed,
    required this.avg_profit_loss,
    required this.avg_profit_loss_txt,
    this.is_login,
  });

  User copyWith({
    int? id,
    String? email,
    String? phone,
    int? level,
    String? type,
    int? status,
    String? fullname,
    String? nickname,
    String? avatar,
    String? investment_experience,
    String? education_level,
    String? archievement,
    String? introduction,
    String? id_card_image_front,
    String? id_card_image_back,
    int? id_card_confirmed,
    int? g_points,
    int? total_followers,
    int? total_followed,
    double? avg_profit_loss,
    String? avg_profit_loss_txt,
    int? is_login,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      level: level ?? this.level,
      type: type ?? this.type,
      fullname: fullname ?? this.fullname,
      nickname: nickname ?? this.nickname,
      avatar: avatar ?? this.avatar,
      investment_experience: investment_experience ?? this.investment_experience,
      education_level: education_level ?? this.education_level,
      archievement: archievement ?? this.archievement,
      introduction: introduction ?? this.introduction,
      id_card_image_front: id_card_image_front ?? this.id_card_image_front,
      id_card_image_back: id_card_image_back ?? this.id_card_image_back,
      id_card_confirmed: id_card_confirmed ?? this.id_card_confirmed,
      g_points: g_points ?? this.g_points,
      total_followers: total_followers ?? this.total_followers,
      total_followed: total_followed ?? this.total_followed,
      avg_profit_loss: avg_profit_loss ?? this.avg_profit_loss,
      avg_profit_loss_txt: avg_profit_loss_txt ?? this.avg_profit_loss_txt,
      is_login: is_login ?? this.is_login,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'email': email,
      'phone': phone,
      'level': level,
      'type': type,
      'fullname': fullname,
      'nickname': nickname,
      'avatar': avatar,
      'investment_experience': investment_experience,
      'education_level': education_level,
      'archievement': archievement,
      'introduction': introduction,
      'id_card_image_front': id_card_image_front,
      'id_card_image_back': id_card_image_back,
      'id_card_confirmed': id_card_confirmed,
      'g_points': g_points,
      'total_followers': total_followers,
      'total_followed': total_followed,
      'avg_profit_loss': avg_profit_loss,
      'avg_profit_loss_txt': avg_profit_loss_txt,
      'is_login': is_login,
    };
  }

  // Method fromMap đã sửa để handle type conversion an toàn
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id']?.toInt() ?? 0,
      email: map['email']?.toString() ?? '',
      phone: map['phone']?.toString() ?? '',
      level: map['level']?.toInt() ?? 0,
      type: map['type'] == null || map['type'].toString().isEmpty
          ? null
          : map['type'].toString(),
      fullname: map['fullname']?.toString() ?? '',
      nickname: map['nickname']?.toString(),
      avatar: map['avatar']?.toString(),
      investment_experience: map['investment_experience']?.toString(),
      education_level: map['education_level']?.toString(),
      archievement: map['archievement']?.toString(),
      introduction: map['introduction']?.toString(),
      id_card_image_front: map['id_card_image_front']?.toString(),
      id_card_image_back: map['id_card_image_back']?.toString(),
      id_card_confirmed: map['id_card_confirmed']?.toInt() ?? 0,
      g_points: map['g_points']?.toInt() ?? 0,
      total_followers: map['total_followers']?.toInt() ?? 0,
      total_followed: map['total_followed']?.toInt() ?? 0,
      // Xử lý avg_profit_loss có thể là int hoặc double
      avg_profit_loss: (map['avg_profit_loss'] is int)
          ? (map['avg_profit_loss'] as int).toDouble()
          : map['avg_profit_loss']?.toDouble() ?? 0.0,
      avg_profit_loss_txt: map['avg_profit_loss_txt']?.toString() ?? '',
      is_login: map['is_login']?.toInt(),
    );
  }

  String toJson() => json.encode(toMap());

  factory User.fromJson(String source) =>
      User.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'User(id: $id, email: $email, phone: $phone, level: $level, type: $type, fullname: $fullname, nickname: $nickname, avatar: $avatar, investment_experience: $investment_experience, education_level: $education_level, archievement: $archievement, introduction: $introduction, id_card_image_front: $id_card_image_front, id_card_image_back: $id_card_image_back, id_card_confirmed: $id_card_confirmed, g_points: $g_points, total_followers: $total_followers, total_followed: $total_followed, avg_profit_loss: $avg_profit_loss, avg_profit_loss_txt: $avg_profit_loss_txt, is_login: $is_login)';
  }

  @override
  bool operator ==(covariant User other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.email == email &&
        other.phone == phone &&
        other.level == level &&
        other.type == type &&
        other.fullname == fullname &&
        other.nickname == nickname &&
        other.avatar == avatar &&
        other.investment_experience == investment_experience &&
        other.education_level == education_level &&
        other.archievement == archievement &&
        other.introduction == introduction &&
        other.id_card_image_front == id_card_image_front &&
        other.id_card_image_back == id_card_image_back &&
        other.id_card_confirmed == id_card_confirmed &&
        other.g_points == g_points &&
        other.total_followers == total_followers &&
        other.total_followed == total_followed &&
        other.avg_profit_loss == avg_profit_loss &&
        other.avg_profit_loss_txt == avg_profit_loss_txt &&
        other.is_login == is_login;
  }

  @override
  int get hashCode {
    return id.hashCode ^
    email.hashCode ^
    phone.hashCode ^
    level.hashCode ^
    type.hashCode ^
    fullname.hashCode ^
    nickname.hashCode ^
    avatar.hashCode ^
    investment_experience.hashCode ^
    education_level.hashCode ^
    archievement.hashCode ^
    introduction.hashCode ^
    id_card_image_front.hashCode ^
    id_card_image_back.hashCode ^
    id_card_confirmed.hashCode ^
    g_points.hashCode ^
    total_followers.hashCode ^
    total_followed.hashCode ^
    avg_profit_loss.hashCode ^
    avg_profit_loss_txt.hashCode ^
    is_login.hashCode;
  }
}