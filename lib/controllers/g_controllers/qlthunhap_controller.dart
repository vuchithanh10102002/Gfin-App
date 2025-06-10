import 'dart:convert';

import 'package:get/get.dart';
import 'package:gfin/controllers/app_controllers/user_controller.dart';
import 'package:gfin/models/login/request_data.dart';
import 'package:gfin/services/repository/access_server_repository.dart';
import 'package:gfin/services/response/api_response.dart';

class QLThuNhapController extends GetxController {
  final AccessServerRepository accessServerRepository =
      AccessServerRepository();
  final UserController userController = Get.find<UserController>();

  final Rx<ApiResponse<Map<String, dynamic>>> thunhapRes =
      ApiResponse<Map<String, dynamic>>.completed({}).obs;
  final Rx<ApiResponse<List<dynamic>>> optionPortfolioRes =
      ApiResponse<List<dynamic>>.completed([]).obs;

  // Biến lưu trữ danh sách thu nhập theo tháng/năm
  final RxList<Map<String, dynamic>> monthlyIncomes =
      <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> yearlyIncomes =
      <Map<String, dynamic>>[].obs;

  // Biến đếm số lần đã tải
  final RxInt backwardCount = 1.obs;

  // Trạng thái loading khi tải thêm
  final RxBool isLoadingMore = false.obs;

  // Kiểm tra còn dữ liệu để tải không
  final RxBool hasMoreData = true.obs;

  // Lưu loại view hiện tại
  final RxString currentType = 'month'.obs;

  // Thêm biến để theo dõi trạng thái đã tải dữ liệu chưa
  final RxBool monthDataLoaded = false.obs;
  final RxBool yearDataLoaded = false.obs;

  // Biến đếm riêng cho mỗi loại view
  final RxInt monthBackwardCount = 1.obs;
  final RxInt yearBackwardCount = 1.obs;

  // Trạng thái hasMore riêng cho mỗi loại
  final RxBool hasMoreMonthData = true.obs;
  final RxBool hasMoreYearData = true.obs;

  // Quản lý danh sách người theo dõi
  final RxList<Map<String, dynamic>> followingUsers = <Map<String, dynamic>>[].obs;
  final RxInt currentPage = 1.obs;
  final RxBool hasMoreFollowers = true.obs;
  final RxBool isLoadingFollowers = false.obs;
  final RxInt totalFollowers = 0.obs;
  final RxBool checkFirst = true.obs;

  void setThunhapRes(ApiResponse<Map<String, dynamic>> res) {
    thunhapRes.value = res;
  }

  void setOptionPortfolioRes(ApiResponse<List<dynamic>> res) {
    optionPortfolioRes.value = res;
  }

  @override
  void onInit() {
    super.onInit();
    fetchQlthunhap();
    fetchIncome(type: 'month');
    getOptionPortfolio();
  }

  RxInt _getBackwardCount(String type) {
    return type == 'month' ? monthBackwardCount : yearBackwardCount;
  }

  RxBool _getHasMoreData(String type) {
    return type == 'month' ? hasMoreMonthData : hasMoreYearData;
  }

  Future<void> fetchQlthunhap() async {
    setThunhapRes(ApiResponse.loading());
    try {
      RequestData req = RequestData(query: 'wallet_detail', data: '');
      final response = await accessServerRepository.postData(req.toMap());
      setThunhapRes(ApiResponse.completed(response));
    } catch (e) {
      setThunhapRes(ApiResponse.error('Failed to fetch data'));
    }
  }

  // Hàm parse dữ liệu từ định dạng "{MM/YYYY: value}" hoặc "{YYYY: value}"
  Map<String, dynamic> _parseData(String key, String value, String type) {
    if (type == 'month') {
      final parts = key.split('/');
      return {
        'month': parts[0],
        'year': parts[1],
        'income_txt': value.replaceAll('đ', '')
      };
    } else {
      return {'year': key, 'income_txt': value.replaceAll('đ', '')};
    }
  }

  RxList<Map<String, dynamic>> _getIncomesList(String type) {
    return type == 'month' ? monthlyIncomes : yearlyIncomes; 
  }

  Future<void> fetchIncome({String type = 'month'}) async {
    currentType.value = type;

    // Kiểm tra nếu đã tải dữ liệu rồi thì không cần tải lại
    if ((type == 'month' &&
            monthDataLoaded.value &&
            monthBackwardCount.value == 1) ||
        (type == 'year' &&
            yearDataLoaded.value &&
            yearBackwardCount.value == 1)) {
      return;
    }

    try {
      RequestData req = RequestData(
          query: 'income_report',
          data: jsonEncode(
              {'backward': _getBackwardCount(type).value, 'type': type}));

      final response = await accessServerRepository.postData(req.toMap());

      if (response != null) {
        List<Map<String, dynamic>> formattedData = [];

        // Kiểm tra kiểu dữ liệu của response
        if (response is Map<String, dynamic>) {
          // Trường hợp response là Map
          response.forEach((key, value) {
            if (key is String && value is String) {
              formattedData.add(_parseData(key, value, type));
            }
          });
        } else if (response is Map) {
          // Trường hợp response là Map nhưng không phải String key/value
          (response as Map).forEach((key, value) {
            if (key != null && value != null) {
              formattedData.add(_parseData(key.toString(), value.toString(), type));
            }
          });
        } else if (response is List) {
          // Trường hợp response là List
          for (var item in response) {
            if (item is Map) {
            }
          }
        } else {
          // Đánh dấu đã tải xong ngay cả khi không parse được
          if (type == 'month') {
            monthDataLoaded.value = true;
          } else {
            yearDataLoaded.value = true;
          }
          return;
        }

        // Sắp xếp theo thời gian
        if (type == 'month') {
          formattedData.sort((a, b) {
            int yearCompare =
            int.parse(b['year']).compareTo(int.parse(a['year']));
            if (yearCompare != 0) return yearCompare;
            return int.parse(b['month']).compareTo(int.parse(a['month']));
          });
        } else {
          formattedData.sort(
                  (a, b) => int.parse(b['year']).compareTo(int.parse(a['year'])));
        }

        if (formattedData.isEmpty) {
          _getHasMoreData(type).value = false;
          // Đánh dấu đã tải xong ngay cả khi rỗng
          if (type == 'month') {
            monthDataLoaded.value = true;
          } else {
            yearDataLoaded.value = true;
          }
          return;
        }

        final incomesList = _getIncomesList(type);

        // Nếu là lần đầu tiên, gán trực tiếp và đánh dấu đã tải
        if (_getBackwardCount(type).value == 1) {
          incomesList.value = formattedData;
          if (type == 'month') {
            monthDataLoaded.value = true;
          } else {
            yearDataLoaded.value = true;
          }
        } else {
          // Nếu là lần sau, thêm vào cuối danh sách hiện tại
          incomesList.addAll(formattedData);
        }
      } else {
        // Trường hợp response null
        if (type == 'month') {
          monthDataLoaded.value = true;
        } else {
          yearDataLoaded.value = true;
        }
      }
    } catch (e) {
      print('Error fetching income data: $e');
    }
  }

  Future<void> loadMoreMonths({String? type}) async {
    final currentType = type ?? this.currentType.value;
    if (!_getHasMoreData(currentType).value || isLoadingMore.value) return;

    try {
      isLoadingMore.value = true;
      _getBackwardCount(currentType).value++;
      await fetchIncome(type: currentType);
    } finally {
      isLoadingMore.value = false;
    }
  }

  Future<void> getOptionPortfolio() async {
    setOptionPortfolioRes(ApiResponse.loading());
    try {
      RequestData req = RequestData(query: 'portfolio_option', data: '');

      final response = await accessServerRepository.postData(req.toMap());

      if (response != null) {
        // Convert Map to List of Maps with id and title
        List<Map<String, dynamic>> portfolioList = [];
        (response as Map<String, dynamic>).forEach((key, value) {
          portfolioList.add({
            'id': key,
            'title': value.toString(),
          });
        });

        // Sort the list by id
        portfolioList.sort((a, b) => int.parse(a['id'].toString())
            .compareTo(int.parse(b['id'].toString())));

        if(checkFirst.value) {
          await getFollowingUsers(portfolioId: portfolioList[0]['id']);
          checkFirst.value = false;
        }

        setOptionPortfolioRes(ApiResponse.completed(portfolioList));
      } else {
        setOptionPortfolioRes(ApiResponse.error('No portfolios found'));
      }
    } catch (e) {
      setOptionPortfolioRes(ApiResponse.error('Failed to fetch portfolios'));
    }
  }

  // Cập nhật hàm reset để chỉ reset dữ liệu của loại view hiện tại
  void resetState({String? type}) {
    final targetType = type ?? currentType.value;
    if (targetType == 'month') {
      monthBackwardCount.value = 1;
      hasMoreMonthData.value = true;
      monthlyIncomes.clear();
      monthDataLoaded.value = false;
    } else {
      yearBackwardCount.value = 1;
      hasMoreYearData.value = true;
      yearlyIncomes.clear();
      yearDataLoaded.value = false;
    }
  }

  Future<void> getFollowingUsers({String? portfolioId, bool isLoadMore = false}) async {
    if (!isLoadMore) {
      isLoadingFollowers.value = true;
      currentPage.value = 1;
      followingUsers.clear();
    }

    if (!hasMoreFollowers.value && isLoadMore) return;

    try {
      final String selectedPortfolioId = portfolioId ?? 
          (optionPortfolioRes.value.data?.isNotEmpty == true ? 
          optionPortfolioRes.value.data![0]['id'].toString() : '');

      if (selectedPortfolioId.isEmpty) return;

      RequestData req = RequestData(
        query: 'following_user_list',
        data: jsonEncode({
          'portfolio_id': selectedPortfolioId,
          'page': currentPage.value,
        })
      );
      
      final response = await accessServerRepository.postData(req.toMap());

      if (response != null) {
        final List<dynamic> users = response['data'] ?? [];
        totalFollowers.value = response['total'] ?? 0;

        if (isLoadMore) {
          followingUsers.addAll(users.cast<Map<String, dynamic>>());
        } else {
          followingUsers.value = users.cast<Map<String, dynamic>>();
        }

        hasMoreFollowers.value = users.isNotEmpty;
        if (hasMoreFollowers.value) currentPage.value++;
      }
    } catch (e) {
      print('Error fetching following users: $e');
    } finally {
      isLoadingFollowers.value = false;
    }
  }

  Future<void> loadMoreFollowers({String? portfolioId}) async {
    if (!hasMoreFollowers.value || isLoadingFollowers.value) return;
    await getFollowingUsers(portfolioId: portfolioId, isLoadMore: true);
  }
}
