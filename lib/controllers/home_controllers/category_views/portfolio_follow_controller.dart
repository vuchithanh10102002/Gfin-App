import 'dart:convert';

import 'package:get/get.dart';
import 'package:gfin/controllers/home_controllers/category_views/sort_controller.dart';

import '../../../models/login/request_data.dart';
import '../../../services/repository/access_server_repository.dart';
import '../../../services/response/api_response.dart';
import '../../../services/response/api_status.dart';

class PortfolioFollowController extends GetxController {
  final AccessServerRepository accessServerRepository =
      AccessServerRepository();
  final SortController sortController = Get.put(SortController());

  final List<Map<String, dynamic>> tabItems = [
    {
      'icon': 'assets/icons/pin.svg',
      'filter': 'pinned',
    },
    {
      'title': 'Tất cả',
      'filter': '',
    },
    {
      'title': 'Mới nhất',
      'filter': 'newest',
    },
    // {
    //   'title': 'Bất động sản',
    //   'filter': '',
    //   'disable': false
    // },
    // {
    //   'title': 'Ngân hàng',
    //   'filter': '',
    //   'disable': false
    // }
  ];

  //sort
  final RxBool checkFollow = false.obs;
  final RxBool checkRating = false.obs;
  final RxBool checkProfit = false.obs;
  final RxString sort = ''.obs;

  final RxMap<String, List<dynamic>> tabDataMap = <String, List<dynamic>>{}.obs;
  final RxMap<String, ApiResponse<List<dynamic>>> tabApiResponseMap =
      <String, ApiResponse<List<dynamic>>>{}.obs;
  final RxMap<String, int> tabPageMap = <String, int>{}.obs;
  final RxMap<String, bool> tabLoadingMoreMap = <String, bool>{}.obs;
  final RxMap<String, bool> tabHasMoreMap = <String, bool>{}.obs;

  final Rx<ApiResponse<List<dynamic>>> portFolioStockRes =
      ApiResponse<List<dynamic>>.completed(null).obs;

  final RxInt currentIndex = 0.obs;
  int get currentIndexValue => currentIndex.value;
  String get currentFilter => tabItems[currentIndexValue]['filter'];

  @override
  void onInit() {
    super.onInit();
    initData();
  }

  void initData() async {
    // Initialize tất cả tabs
    for (var item in tabItems) {
      String filter = item['filter'];
      tabDataMap[filter] = [];
      tabApiResponseMap[filter] = ApiResponse.completed([]);
      tabPageMap[filter] = 0;
      tabLoadingMoreMap[filter] = false;
      tabHasMoreMap[filter] = true;
    }
    // Load data cho tab đầu tiên
    fetchPortfolioFollow(currentFilter);
  }

  void setPortFolioStockRes(ApiResponse<List<dynamic>> res) {
    portFolioStockRes.value = res;
  }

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
    if (currentIndex.value != index) {
      currentIndex.value = index;
      String filter = tabItems[index]['filter'];

      bool needFetchData = !tabDataMap.containsKey(filter) ||
          (tabDataMap[filter]!.isEmpty &&
              tabApiResponseMap[filter]?.status != Status.loading);

      if (needFetchData) {
        fetchPortfolioFollow(filter);
      }
    }
  }

  Future<void> fetchPortfolioFollow(String filter,
      {bool loadMore = false}) async {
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
        'type': filter,
        'sort': sort.value,
        'filter': sortController.filterData.value
      };

      RequestData requestData = RequestData(
        query: 'following_portfolio_list',
        data: jsonEncode(requestPayload),
      );

      final List<dynamic> response =
          await accessServerRepository.postData(requestData.toMap());

      if (response.isNotEmpty) {
        setTabData(filter, response, append: loadMore);
        setTabApiResponse(filter, ApiResponse.completed(tabDataMap[filter]));

        // Tăng page number cho lần load more tiếp theo
        tabPageMap[filter] = currentPage + 1;

        // Kiểm tra xem còn data để load không (giả sử nếu response < 20 items thì hết data)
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
    } catch (e, s) {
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

  Future<void> fetchGetStockPortfolioById(int id) async {
    setPortFolioStockRes(ApiResponse.loading());
    try {
      RequestData requestData = RequestData(
          query: 'portfolio_stock_list',
          data: jsonEncode({'portfolio_id': id}));

      final Map<String, dynamic> response =
          await accessServerRepository.postData(requestData.toMap());

      setPortFolioStockRes(ApiResponse.completed(response['data']));
    } catch (e, s) {
      s.printError();
      setPortFolioStockRes(ApiResponse.completed(null));
    }
  }

  void resetAllTabs() {
    for (var item in tabItems) {
      String type = item['filter'];
      tabDataMap[type] = [];
      tabPageMap[type] = 0;
      tabHasMoreMap[type] = true;
      tabLoadingMoreMap[type] = false;
    }
  }

  void changeSort() {
    // Reset và reload tất cả tabs
    resetAllTabs();

    // Fetch lại data cho tab hiện tại với sort mới
    fetchPortfolioFollow(currentFilter);
  }

  // Method để refresh data của tab hiện tại
  Future<void> refreshCurrentTab() async {
    await fetchPortfolioFollow(currentFilter);
  }

  // Method để load more data của tab hiện tại
  Future<void> loadMoreCurrentTab() async {
    await fetchPortfolioFollow(currentFilter, loadMore: true);
  }

  // Getter để lấy data của tab hiện tại
  List<dynamic> get currentTabData => tabDataMap[currentFilter] ?? [];

  ApiResponse<List<dynamic>> get currentTabApiResponse =>
      tabApiResponseMap[currentFilter] ?? ApiResponse.completed([]);

  bool get isLoadingMore => tabLoadingMoreMap[currentFilter] ?? false;

  bool get hasMoreData => tabHasMoreMap[currentFilter] ?? true;
}
