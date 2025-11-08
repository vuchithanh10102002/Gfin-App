import 'dart:convert';

class Portfolio {
  final int id;
  final int owner_id;
  String title;
  String description;
  String image;
  int fee;
  int limit_followers;
  int total_stock_symbols;
  int total_followers;
  int? total_rates;
  double? avg_star;
  double avg_profit_loss;
  String avg_profit_loss_txt;
  int status;
  String? removed_in;
  String? expired;
  Map<String, String>? statistics;
  Map<String, String>? effectives;

  Portfolio({
    required this.id,
    required this.owner_id,
    required this.title,
    required this.description,
    required this.image,
    required this.fee,
    required this.limit_followers,
    required this.total_stock_symbols,
    required this.total_followers,
    this.total_rates,
    this.avg_star,
    required this.avg_profit_loss,
    required this.avg_profit_loss_txt,
    required this.status,
    this.removed_in,
    this.expired,
    this.statistics,
    this.effectives,
  });

  Portfolio copyWith({
    int? id,
    int? owner_id,
    String? title,
    String? description,
    String? image,
    int? fee,
    int? limit_followers,
    int? total_stock_symbols,
    int? total_followers,
    int? total_rates,
    double? avg_star,
    double? avg_profit_loss,
    String? avg_profit_loss_txt,
    int? status,
    String? removed_in,
    String? expired,
    Map<String, String>? statistics,
    Map<String, String>? effectives,
  }) {
    return Portfolio(
      id: id ?? this.id,
      owner_id: owner_id ?? this.owner_id,
      title: title ?? this.title,
      description: description ?? this.description,
      image: image ?? this.image,
      fee: fee ?? this.fee,
      limit_followers: limit_followers ?? this.limit_followers,
      total_stock_symbols: total_stock_symbols ?? this.total_stock_symbols,
      total_followers: total_followers ?? this.total_followers,
      total_rates: total_rates ?? this.total_rates,
      avg_star: avg_star ?? this.avg_star,
      avg_profit_loss: avg_profit_loss ?? this.avg_profit_loss,
      avg_profit_loss_txt: avg_profit_loss_txt ?? this.avg_profit_loss_txt,
      status: status ?? this.status,
      removed_in: removed_in ?? this.removed_in,
      expired: expired ?? this.expired,
      statistics: statistics ?? this.statistics,
      effectives: effectives ?? this.effectives,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'owner_id': owner_id,
      'title': title,
      'description': description,
      'image': image,
      'fee': fee,
      'limit_followers': limit_followers,
      'total_stock_symbols': total_stock_symbols,
      'total_followers': total_followers,
      'total_rates': total_rates,
      'avg_star': avg_star,
      'avg_profit_loss': avg_profit_loss,
      'avg_profit_loss_txt': avg_profit_loss_txt,
      'status': status,
      'removed_in': removed_in,
      'expired': expired,
      'statistics': statistics,
      'effectives': effectives,
    };
  }

  factory Portfolio.fromMap(Map<String, dynamic> map) {
    return Portfolio(
      id: map['id'] as int,
      owner_id: map['owner_id'] as int,
      title: map['title'] as String,
      description: map['description'] as String,
      image: map['image'] as String,
      fee: map['fee'] as int,
      limit_followers: map['limit_followers'] as int,
      total_stock_symbols: map['total_stock_symbols'] as int,
      total_followers: map['total_followers'] as int,
      total_rates: map['total_rates'] as int?,
      avg_star: (map['avg_star'] as num?)?.toDouble(),
      avg_profit_loss: (map['avg_profit_loss'] as num).toDouble(),
      avg_profit_loss_txt: map['avg_profit_loss_txt'] as String,
      status: map['status'] as int,
      removed_in: map['removed_in'] as String?,
      expired: map['expired'] as String?,
      // Fix cho statistics - check xem có phải Map không
      statistics: _parseMapFromDynamic(map['statistics']),
      // Fix cho effectives - check xem có phải Map không
      effectives: _parseMapFromDynamic(map['effectives']),
    );
  }

  // Helper method để parse Map từ dynamic data
  static Map<String, String>? _parseMapFromDynamic(dynamic data) {
    if (data == null) return null;
    if (data is List && data.isEmpty) return null; // Trường hợp là mảng rỗng []
    if (data is Map) {
      // Sử dụng map để convert tất cả values thành String
      return data.map<String, String>((key, value) {
        return MapEntry(
            key.toString(),
            value?.toString() ?? ''
        );
      });
    }
    return null;
  }

  String toJson() => json.encode(toMap());

  factory Portfolio.fromJson(String source) =>
      Portfolio.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Portfolio(id: $id, owner_id: $owner_id, title: $title, description: $description, image: $image, fee: $fee, limit_followers: $limit_followers, total_stock_symbols: $total_stock_symbols, total_followers: $total_followers, avg_star: $avg_star, total_rates: $total_rates, avg_profit_loss: $avg_profit_loss, avg_profit_loss_txt: $avg_profit_loss_txt, status: $status, removed_in: $removed_in, expired: $expired, statistics: $statistics, effectives: $effectives)';
  }

  @override
  bool operator ==(covariant Portfolio other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.owner_id == owner_id &&
        other.title == title &&
        other.description == description &&
        other.image == image &&
        other.fee == fee &&
        other.limit_followers == limit_followers &&
        other.total_stock_symbols == total_stock_symbols &&
        other.total_followers == total_followers &&
        other.total_rates == total_rates &&
        other.avg_star == avg_star &&
        other.avg_profit_loss == avg_profit_loss &&
        other.avg_profit_loss_txt == avg_profit_loss_txt &&
        other.status == status &&
        other.removed_in == removed_in &&
        other.expired == expired &&
        _mapEquals(other.statistics, statistics) &&
        _mapEquals(other.effectives, effectives);
  }

  @override
  int get hashCode {
    return id.hashCode ^
    owner_id.hashCode ^
    title.hashCode ^
    description.hashCode ^
    image.hashCode ^
    fee.hashCode ^
    limit_followers.hashCode ^
    total_stock_symbols.hashCode ^
    total_followers.hashCode ^
    total_rates.hashCode ^
    avg_star.hashCode ^
    avg_profit_loss.hashCode ^
    avg_profit_loss_txt.hashCode ^
    status.hashCode ^
    removed_in.hashCode ^
    expired.hashCode ^
    statistics.hashCode ^
    effectives.hashCode;
  }

  // Helper method để so sánh Map
  bool _mapEquals(Map<String, String>? a, Map<String, String>? b) {
    if (a == null && b == null) return true;
    if (a == null || b == null) return false;
    if (a.length != b.length) return false;
    for (final key in a.keys) {
      if (!b.containsKey(key) || a[key] != b[key]) return false;
    }
    return true;
  }
}