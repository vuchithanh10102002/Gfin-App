import 'dart:convert';

import 'package:get/get.dart';

import '../../models/login/request_data.dart';
import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';

class RankingController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();

  final List<Map<String, dynamic>> tabItems = [
    {
      'icon': 'assets/icons/pin.svg',
      'filter': 'pinned'
    },
    {
      'title': 'Hot',
      'filter': 'highest'
    },
    {
      'title': 'Mới nhất',
      'filter': 'newest'
    },
    // {
    //   'title': 'Bất động sản',
    // },
    // {
    //   'title': 'Ngân hàng',
    // },
  ];

  //sort
  final RxBool checkFollow = false.obs;
  final RxBool checkRating = false.obs;
  final RxBool checkProfit = false.obs;
  final RxString sort = ''.obs;

  final RxMap<String, List<dynamic>> tabDataMap = <String, List<dynamic>>{}.obs;
  final RxMap<String, ApiResponse<List<dynamic>>> tabApiResponseMap = <String, ApiResponse<List<dynamic>>>{}.obs;
  final RxMap<String, int> tabPageMap = <String, int>{}.obs;
  final RxMap<String, bool> tabLoadingMoreMap = <String, bool>{}.obs;
  final RxMap<String, bool> tabHasMoreMap = <String, bool>{}.obs;

  final RxInt currentIndex = 0.obs;
  int get currentIndexValue => currentIndex.value;
  String get currentFilter => tabItems[currentIndexValue]['filter'];

  void setTabData(String filter, List<dynamic> data, {bool append = false}) {
    if (append && tabDataMap.containsKey(filter)) {
      tabDataMap[filter] = [...tabDataMap[filter]!, ...data];
    } else {
      tabDataMap[filter] = data;
    }
  }

  void setTabApiResponse(String filter, ApiResponse<List<dynamic>> response) {
    tabApiResponseMap[filter] = response;
  }

  void setCurrentIndex(int index) {
    currentIndex.value = index;
    // Load data cho tab mới nếu chưa có
    String filter = tabItems[index]['filter'];
    if (!tabDataMap.containsKey(filter) || tabDataMap[filter]!.isEmpty) {
      fetchPortfolioRanking(filter);
    }
  }

  @override
  void onInit() {
    super.onInit();
    // initData();
  }

  void initData() async {
    // Initialize tất cả tabs
    for (var item in tabItems) {
      String filter = item['filter'];
      tabDataMap[filter] = [];
      tabApiResponseMap[filter] = ApiResponse.completed([]);
      tabPageMap[filter] = 1;
      tabLoadingMoreMap[filter] = false;
      tabHasMoreMap[filter] = true;
    }
    // Load data cho tab đầu tiên
    fetchPortfolioRanking(currentFilter);
  }

  Future<void> fetchPortfolioRanking(String filter, {bool loadMore = false}) async {
    // Nếu đang loading more thì không cho phép gọi lại
    if (loadMore && tabLoadingMoreMap[filter] == true) return;

    // Nếu không còn data để load more
    if (loadMore && tabHasMoreMap[filter] == false) return;

    try {
      if (loadMore) {
        tabLoadingMoreMap[filter] = true;
      } else {
        setTabApiResponse(filter, ApiResponse.loading());
        tabPageMap[filter] = 1;
      }

      int currentPage = tabPageMap[filter] ?? 1;

      Map<String, dynamic> requestPayload = {
        'page': currentPage,
        'filter': filter,
        'sort': sort.value
      };

      RequestData requestData = RequestData(
        query: 'portfolio_ranking',
        data: jsonEncode(requestPayload),
      );

      final List<dynamic> response = await accessServerRepository.postData(requestData.toMap());

      if (response.isNotEmpty) {
        setTabData(filter, response, append: loadMore);
        setTabApiResponse(filter, ApiResponse.completed(tabDataMap[filter]));

        tabPageMap[filter] = currentPage + 1;

        if (response.length < 10) {
          tabHasMoreMap[filter] = false;
        }
      } else {
        // Không có data mới
        tabHasMoreMap[filter] = false;
        if (!loadMore) {
          setTabApiResponse(filter, ApiResponse.completed([]));
        }
      }

    } catch(e, s) {
      print('Error fetching user ranking: $e');
      s.printError();
      if (!loadMore) {
        setTabApiResponse(filter, ApiResponse.error(e.toString()));
      }
    } finally {
      if (loadMore) {
        tabLoadingMoreMap[filter] = false;
      }
    }
  }

  void resetAllTabs() {
    for (var item in tabItems) {
      String type = item['filter'];
      tabDataMap[type] = [];
      tabPageMap[type] = 1;
      tabHasMoreMap[type] = true;
      tabLoadingMoreMap[type] = false;
    }
  }

  void changeSort() {
    // Reset và reload tất cả tabs
    resetAllTabs();

    // Fetch lại data cho tab hiện tại với sort mới
    fetchPortfolioRanking(currentFilter);
  }

  // Method để refresh data của tab hiện tại
  Future<void> refreshCurrentTab() async {
    await fetchPortfolioRanking(currentFilter);
  }

  // Method để load more data của tab hiện tại
  Future<void> loadMoreCurrentTab() async {
    await fetchPortfolioRanking(currentFilter, loadMore: true);
  }

  // Getter để lấy data của tab hiện tại
  List<dynamic> get currentTabData => tabDataMap[currentFilter] ?? [];

  ApiResponse<List<dynamic>> get currentTabApiResponse =>
      tabApiResponseMap[currentFilter] ?? ApiResponse.completed([]);

  bool get isLoadingMore => tabLoadingMoreMap[currentFilter] ?? false;

  bool get hasMoreData => tabHasMoreMap[currentFilter] ?? true;




}