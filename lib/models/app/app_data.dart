class AppData {
  final dynamic userInfo; // Có thể là Map hoặc List
  final List<Map<String, dynamic>>? trending; // Đã sửa từ List<String> thành List<Map>
  final List<int> followingPortfolio;
  final Map<int, String> expiredPortfolio; // Đã sửa tên field và thêm parser
  final List<dynamic>? command;
  final AppConfigs configs;

  AppData({
    this.userInfo,
    this.trending,
    required this.followingPortfolio,
    required this.expiredPortfolio,
    this.command,
    required this.configs,
  });

  factory AppData.fromJson(Map<String, dynamic> json) {
    return AppData(
      userInfo: json['user_info'],
      trending: _parseTrendingList(json['trending']),
      followingPortfolio: _parseIntList(json['following_portfolio']),
      expiredPortfolio: _parseExpiredPortfolio(json['expired_following']), // Sử dụng 'expired_following'
      command: _parseDynamicList(json['command']),
      configs: AppConfigs.fromJson(json['configs'] ?? {}),
    );
  }

  factory AppData.fromMap(Map<String, dynamic> map) {
    return AppData(
      userInfo: map['user_info'],
      trending: _parseTrendingList(map['trending']),
      followingPortfolio: _parseIntList(map['following_portfolio']),
      expiredPortfolio: _parseExpiredPortfolio(map['expired_following']), // Sử dụng 'expired_following'
      command: _parseDynamicList(map['command']),
      configs: AppConfigs.fromMap(map['configs'] ?? {}),
    );
  }

  // Helper method mới để parse trending list
  static List<Map<String, dynamic>>? _parseTrendingList(dynamic value) {
    if (value == null) return null;
    if (value is List) {
      return value.map((item) {
        if (item is Map<String, dynamic>) {
          return item;
        } else if (item is Map) {
          // Chuyển Map<dynamic, dynamic> thành Map<String, dynamic>
          return Map<String, dynamic>.from(item);
        }
        return <String, dynamic>{}; // Trả về Map rỗng nếu không parse được
      }).toList();
    }
    return null;
  }

  // Helper method mới để parse expired portfolio
  static Map<int, String> _parseExpiredPortfolio(dynamic value) {
    if (value == null) return {};

    if (value is Map) {
      final Map<int, String> result = {};
      value.forEach((key, val) {
        // Parse key thành int
        int intKey;
        if (key is int) {
          intKey = key;
        } else if (key is String) {
          intKey = int.tryParse(key) ?? 0;
        } else {
          intKey = 0;
        }

        // Parse value thành String (giữ nguyên format ngày)
        String stringValue;
        if (val is String) {
          stringValue = val;
        } else {
          stringValue = val?.toString() ?? '';
        }

        result[intKey] = stringValue;
      });
      return result;
    }

    return {};
  }

  // Helper method để parse List<String> an toàn (giữ nguyên cho các trường khác nếu cần)
  static List<String>? _parseStringList(dynamic value) {
    if (value == null) return null;
    if (value is List) {
      return value.map((e) => e?.toString() ?? '').toList();
    }
    return null;
  }

  // Helper method để parse List<dynamic> an toàn
  static List<dynamic>? _parseDynamicList(dynamic value) {
    if (value == null) return null;
    if (value is List) {
      return value.toList();
    }
    return null;
  }

  // Helper method để parse List<int> an toàn
  static List<int> _parseIntList(dynamic value) {
    if (value == null) return [];
    if (value is List) {
      return value.map((e) => AppConfigs._parseInt(e)).toList();
    }
    return [];
  }

  Map<String, dynamic> toJson() {
    return {
      'user_info': userInfo,
      'trending': trending,
      'following_portfolio': followingPortfolio,
      'expired_following': expiredPortfolio, // Đổi tên key cho đúng
      'command': command,
      'configs': configs.toJson(),
    };
  }

  AppData copyWith({
    dynamic userInfo,
    List<Map<String, dynamic>>? trending,
    List<int>? followingPortfolio,
    Map<int, String>? expiredPortfolio,
    List<dynamic>? command,
    AppConfigs? configs,
  }) {
    return AppData(
      userInfo: userInfo ?? this.userInfo,
      trending: trending ?? this.trending,
      followingPortfolio: followingPortfolio ?? this.followingPortfolio,
      expiredPortfolio: expiredPortfolio ?? this.expiredPortfolio,
      command: command ?? this.command,
      configs: configs ?? this.configs,
    );
  }

  // Getter methods để xử lý userInfo an toàn
  Map<String, dynamic>? get userInfoAsMap {
    if (userInfo is Map<String, dynamic>) {
      return userInfo as Map<String, dynamic>;
    }
    return null;
  }

  List<dynamic>? get userInfoAsList {
    if (userInfo is List) {
      return userInfo as List<dynamic>;
    }
    return null;
  }

  bool get isUserInfoEmpty {
    if (userInfo is List) {
      return (userInfo as List).isEmpty;
    }
    if (userInfo is Map) {
      return (userInfo as Map).isEmpty;
    }
    return userInfo == null;
  }

  // Getter methods mới để xử lý trending an toàn
  bool get isTrendingEmpty {
    return trending?.isEmpty ?? true;
  }

  // Helper để lấy trending item theo id
  Map<String, dynamic>? getTrendingById(int id) {
    if (trending == null) return null;
    try {
      return trending!.firstWhere(
            (item) => item['id'] == id,
        orElse: () => <String, dynamic>{},
      );
    } catch (e) {
      return null;
    }
  }

  // Helper để lấy danh sách trending titles
  List<String> get trendingTitles {
    if (trending == null) return [];
    return trending!
        .map((item) => item['title']?.toString() ?? '')
        .where((title) => title.isNotEmpty)
        .toList();
  }

  // Getter methods mới để xử lý expiredPortfolio
  bool get isExpiredPortfolioEmpty {
    return expiredPortfolio.isEmpty;
  }

  // Helper để lấy ngày hết hạn theo portfolio ID
  String? getExpirationDate(int portfolioId) {
    return expiredPortfolio[portfolioId];
  }

  // Helper để lấy danh sách portfolio IDs đã hết hạn
  List<int> get expiredPortfolioIds {
    return expiredPortfolio.keys.toList();
  }

  // Helper để kiểm tra portfolio có hết hạn không
  bool isPortfolioExpired(int portfolioId) {
    return expiredPortfolio.containsKey(portfolioId);
  }

  // Helper để lấy tất cả portfolio hết hạn theo format Map
  Map<int, String> get allExpiredPortfolios {
    return Map.from(expiredPortfolio);
  }
}

class AppConfigs {
  final int conversionRate;
  final int minimumFee;
  final Map<int, int> limitFollowingByVipLevel;
  final Map<int, int> limitStockByVipLevel;

  AppConfigs({
    required this.conversionRate,
    required this.minimumFee,
    required this.limitFollowingByVipLevel,
    required this.limitStockByVipLevel,
  });

  factory AppConfigs.fromJson(Map<String, dynamic> json) {
    return AppConfigs(
      conversionRate: _parseInt(json['conversion_rate']),
      minimumFee: _parseInt(json['minimum_fee']),
      limitFollowingByVipLevel: _parseIntMap(json['limit_following_by_vip_level']),
      limitStockByVipLevel: _parseIntMap(json['limit_stock_by_vip_level']),
    );
  }

  factory AppConfigs.fromMap(Map<String, dynamic> map) {
    return AppConfigs(
      conversionRate: _parseInt(map['conversion_rate']),
      minimumFee: _parseInt(map['minimum_fee']),
      limitFollowingByVipLevel: _parseIntMap(map['limit_following_by_vip_level']),
      limitStockByVipLevel: _parseIntMap(map['limit_stock_by_vip_level']),
    );
  }

  // Helper methods để parse dữ liệu an toàn
  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  static Map<int, int> _parseIntMap(dynamic value) {
    if (value == null) return {};

    // Nếu là Array [20, 25, 30] -> chuyển thành Map {0: 20, 1: 25, 2: 30}
    if (value is List) {
      final Map<int, int> result = {};
      for (int i = 0; i < value.length; i++) {
        result[i] = _parseInt(value[i]);
      }
      return result;
    }

    // Nếu là Map {"0": 20, "1": 25} -> chuyển thành Map {0: 20, 1: 25}
    if (value is Map) {
      final Map<int, int> result = {};
      value.forEach((key, val) {
        final intKey = _parseInt(key);
        final intValue = _parseInt(val);
        result[intKey] = intValue;
      });
      return result;
    }

    return {};
  }

  Map<String, dynamic> toJson() {
    return {
      'conversion_rate': conversionRate,
      'minimum_fee': minimumFee,
      'limit_following_by_vip_level': limitFollowingByVipLevel,
      'limit_stock_by_vip_level': limitStockByVipLevel,
    };
  }

  AppConfigs copyWith({
    int? conversionRate,
    int? minimumFee,
    Map<int, int>? limitFollowingByVipLevel,
    Map<int, int>? limitStockByVipLevel,
  }) {
    return AppConfigs(
      conversionRate: conversionRate ?? this.conversionRate,
      minimumFee: minimumFee ?? this.minimumFee,
      limitFollowingByVipLevel: limitFollowingByVipLevel ?? this.limitFollowingByVipLevel,
      limitStockByVipLevel: limitStockByVipLevel ?? this.limitStockByVipLevel,
    );
  }

  // Helper methods để lấy limit theo vip level
  int getFollowingLimitByVipLevel(int vipLevel) {
    return limitFollowingByVipLevel[vipLevel] ?? 0;
  }

  int getStockLimitByVipLevel(int vipLevel) {
    return limitStockByVipLevel[vipLevel] ?? 0;
  }
}