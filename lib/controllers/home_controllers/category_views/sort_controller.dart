import 'dart:convert';

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:gfin/models/login/request_data.dart';
import 'package:gfin/views/widgets/show_dialog_error.dart';

import '../../../services/repository/access_server_repository.dart';
import '../../../services/response/api_response.dart';

class SortController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();

  final Rx<ApiResponse<List<dynamic>>> userListRes = ApiResponse<List<dynamic>>.completed([]).obs;

  final RxList<dynamic> selectedUserIds = [].obs;
  final RxList<dynamic> selectedUserTitles = [].obs;

  final TextEditingController minFollowerController = TextEditingController();
  final TextEditingController maxFollowerController = TextEditingController();

  var filterData = <String, dynamic>{
    'status': <String>[],
    'total_followers': {
      'min': '',
      'max': '',
    },
    'rating': <int>[],
    'profit': <String>[],
    'owners': <int>[],
  }.obs;

  var filterStatus = <Map<String, dynamic>>[
    {'title': 'Đã chốt', 'value': 'dachot', 'status': false},
    {'title': 'Chưa chốt', 'value': 'chuachot', 'status': false},
  ].obs;

  var filterFollower = <Map<String, dynamic>>[
    {'title': '0-100', 'min': 0, 'max': 100, 'status': false},
    {'title': '100-200', 'min': 100, 'max': 200, 'status': false},
    {'title': '200-300', 'min': 200, 'max': 300, 'status': false},
    {'title': '>300', 'min': 300, 'max': '', 'status': false},
  ].obs;

  var filterRate = <Map<String, dynamic>>[
    {'title': '5 sao', 'value': 5, 'status': false},
    {'title': '4 sao', 'value': 4, 'status': false},
    {'title': '3 sao', 'value': 3, 'status': false},
    {'title': '2 sao', 'value': 2, 'status': false},
    {'title': '1 sao', 'value': 1, 'status': false},
  ].obs;

  var filterProfit = <Map<String, dynamic>>[
    {'title': 'Lãi', 'value': 'lai', 'status': false},
    {'title': 'Lỗ', 'value': 'lo', 'status': false}
  ].obs;

  var isDropdownOpened = false.obs;
  var selectedValue = Rxn<String>();
  var selectedOwners = <int>[].obs;

  final RxString key = ''.obs;

  Function(Map<String, dynamic>)? onFilterChanged;

  @override
  void onInit() {
    super.onInit();
    initData();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void initData() async {
    await fetchSearchUser('');
  }


  void setOnFilterChanged(Function(Map<String, dynamic>)? callback) {
    onFilterChanged = callback;
  }

  void updateMinFollowerRange(String min) {
    filterData.value['total_followers']['min'] = min;


    for (var item in filterFollower) {
      item['status'] = false;
    }
    filterFollower.refresh();

    _notifyFilterChanged();
  }

  void updateMaxFollowerRange(String max) {
    filterData.value['total_followers']['max'] = max;



    for (var item in filterFollower) {
      item['status'] = false;
    }
    filterFollower.refresh();

    _notifyFilterChanged();
  }

  void _notifyFilterChanged() {
    if (onFilterChanged != null) {
      onFilterChanged!(filterData.value);
    }
  }

  void toggleActiveStatus(int index) {
    filterStatus[index]['status'] = !filterStatus[index]['status'];
    filterStatus.refresh();

    // Update filter data
    List<String> statusList = [];
    for (var item in filterStatus) {
      if (item['status'] == true) {
        statusList.add(item['value'].toString());
      }
    }

    filterData.value = {
      ...filterData.value,
      'status': statusList,
    };

    _notifyFilterChanged();
  }

  void toggleActiveFollower(int index) {
    bool currentStatus = filterFollower[index]['status'];

    // Clear all selections first
    for (int i = 0; i < filterFollower.length; i++) {
      filterFollower[i]['status'] = false;
    }

    if (!currentStatus) {
      filterFollower[index]['status'] = true;

      dynamic minValue = filterFollower[index]['min'];
      dynamic maxValue = filterFollower[index]['max'];

      minFollowerController.text = minValue != null ? minValue.toString() : '';
      maxFollowerController.text = maxValue != null ? maxValue.toString() : '';

      filterData.value = {
        ...filterData.value,
        'total_followers': {
          'min': minValue,
          'max': maxValue,
        },
      };
    } else {
      filterData.value = {
        ...filterData.value,
        'total_followers': {
          'min': '',
          'max': '',
        },
      };
    }

    filterFollower.refresh();
    _notifyFilterChanged();
  }

  void toggleActiveRate(int index) {
    filterRate[index]['status'] = !filterRate[index]['status'];
    filterRate.refresh();

    // Update filter data
    List<int> ratingList = [];
    for (var item in filterRate) {
      if (item['status'] == true) {
        ratingList.add(item['value'] as int);
      }
    }

    filterData.value = {
      ...filterData.value,
      'rating': ratingList,
    };

    _notifyFilterChanged();
  }

  void toggleActiveProfit(int index) {
    filterProfit[index]['status'] = !filterProfit[index]['status'];
    filterProfit.refresh();

    // Update filter data
    List<String> profitList = [];
    for (var item in filterProfit) {
      if (item['status'] == true) {
        profitList.add(item['value'].toString());
      }
    }

    filterData.value = {
      ...filterData.value,
      'profit': profitList,
    };

    _notifyFilterChanged();
  }

  void updateSelectedValue(String? value) {
    selectedValue.value = value;
    isDropdownOpened.value = false;
  }

  void updateDropdownState(bool isOpen) {
    isDropdownOpened.value = isOpen;
  }

  void resetFilters() {
    // Reset all filter status
    for (var item in filterStatus) {
      item['status'] = false;
    }
    for (var item in filterFollower) {
      item['status'] = false;
    }
    for (var item in filterRate) {
      item['status'] = false;
    }
    for (var item in filterProfit) {
      item['status'] = false;
    }

    selectedUserIds.value = [];
    selectedUserTitles.value = [];

    // Refresh observable lists
    filterStatus.refresh();
    filterFollower.refresh();
    filterRate.refresh();
    filterProfit.refresh();
    selectedUserTitles.refresh();
    selectedUserIds.refresh();

    // Reset selected owners
    selectedOwners.clear();
    selectedValue.value = null;

    // Reset filter data
    filterData.value = {
      'status': <String>[],
      'total_followers': {
        'min': '',
        'max': '',
      },
      'rating': <int>[],
      'profit': <String>[],
      'owners': <int>[],
    };

    minFollowerController.text = '';
    maxFollowerController.text = '';

    _notifyFilterChanged();
  }

  void applyFilters() {
    int? intMin = int.tryParse(filterData.value['total_followers']['min'] != null ? filterData.value['total_followers']['min'].toString() : '0');
    int? intMax = int.tryParse(filterData.value['total_followers']['max'] != null ? filterData.value['total_followers']['max'].toString() : '0');

    if(intMin != null && intMax != null && intMin > intMax) {
      showDialogError(error: 'Vui lòng nhập số người theo dõi tối thiểu nhỏ hơn số người theo dõi tối đa!');
      return;
    }

    filterData.value['owners'] = selectedUserIds;
  }

  void setUserListRes(ApiResponse<List<dynamic>> res) {
    userListRes.value = res;
  }

  Future<void> fetchSearchUser(String key, {int page = 1}) async {
    RequestData requestData = RequestData(
        query: 'user_search',
        data: jsonEncode({
          'key': key,
          'page': page
        })
    );

    setUserListRes(ApiResponse.loading());
    try {
      final List<dynamic> data = await accessServerRepository.postData(requestData.toMap());

      setUserListRes(ApiResponse.completed(data));


    } catch(e, s) {
      s.printError();
    }


  }
}