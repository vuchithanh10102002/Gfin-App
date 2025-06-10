import 'package:get/get.dart';
import 'dart:convert';
import 'package:flutter/material.dart';

import '../../database/table/token_table.dart';
import '../../models/login/request_data.dart';
import '../../models/table/token.dart';
import '../../models/table/user.dart';
import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';

class UserController extends GetxController {

  final AccessServerRepository _accessServerRepository = AccessServerRepository();
  final Rx<ApiResponse<User>> userRes = ApiResponse<User>.loading().obs;
  final Rx<ApiResponse<Map<String, dynamic>>> userDetailRes = ApiResponse<Map<String, dynamic>>.loading().obs;
  final RxBool isLogin = false.obs;
  final RxMap<String, dynamic> userDetail = <String, dynamic>{}.obs;

  RxInt idUser = 0.obs;

  Map<int, RxList<dynamic>> tabData = {
    0: <dynamic>[].obs, // Search
    1: <dynamic>[].obs, // Danh mục đã tạo
    2: <dynamic>[].obs, // Danh mục theo dõi
    3: <dynamic>[].obs, // Bất động sản
  };

  final Rx<ApiResponse<List<dynamic>>> portFolioSearchRes =
      ApiResponse<List<dynamic>>.completed(null).obs;

  final Rx<ApiResponse<List<dynamic>>> portFolioCreatedRes =
      ApiResponse<List<dynamic>>.completed(null).obs;

  final Rx<ApiResponse<List<dynamic>>> portFolioFollowRes =
      ApiResponse<List<dynamic>>.completed(null).obs;

  final List<Map<String, dynamic>> tabItems = [
    {
      'icon': 'assets/icons/search.svg'
    },
    {
      'title': 'Danh mục đã tạo',
    },
    {
      'title': 'Đang theo dõi'
    },
    {
      'title': 'Bất động sản',
    },
  ];

  void setUserRes(ApiResponse<User> res) {
    userRes.value = res;
  }

  void setUserDetailRes(ApiResponse<Map<String, dynamic>> res) {
    userDetailRes.value = res;
  }

  void setLogin(bool value) {
    this.isLogin.value = value;
  }

  void setPortFolioCreatedRes(ApiResponse<List<dynamic>> res) {
    portFolioCreatedRes.value = res;
  }

  void setPortFolioFollowRes(ApiResponse<List<dynamic>> res) {
    portFolioFollowRes.value = res;
  }

  void setPortFolioSearchRes(ApiResponse<List<dynamic>> res) {
    portFolioSearchRes.value = res;
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  void loadData() async {
    await _fetchPortFolioCreated();
    await _fetchPortFolioFollow();
  }

  Future<void> _fetchGetUser(RequestData req) async {
    try {
      setUserRes(ApiResponse.loading());
      final Map<String, dynamic> data = await _accessServerRepository.postData(req.toMap());


      userDetail.value = data;
      User user = User.fromMap(data);
      Token? token = await TokensTable.getToken();
      user.is_login = token?.is_login;

      debugPrint(user.toString());

      setUserRes(ApiResponse.completed(user));
    } catch (e, s) {
      s.printError();
      setUserRes(ApiResponse.error(e.toString()));
    }
  }

  Future<void> handleGetUser() async {
    await TokensTable.getToken().then((token) async {
      // Chưa đăng nhập thì không lấy data User nữa
      if (token == null || token.user_id == 0) {
        setUserRes(ApiResponse.completed(null));
        return;
        // throw Exception('Lỗi không có App id.');
      }

      Map<String, dynamic> data = {
        //
      };

      RequestData resquestData = RequestData(
        query: 'user_info',
        data: json.encode(data),
      );

      await _fetchGetUser(resquestData);
    });
  }

  Future<void> _fetchUserDetail(RequestData req) async {
    setUserDetailRes(ApiResponse.loading());
    try {
      final Map<String, dynamic> data = await _accessServerRepository.postData(req.toMap());
      userDetail.value = data;

      setUserDetailRes(ApiResponse.completed(data));
    } catch (e, s) {
      s.printError();
      setUserRes(ApiResponse.error(e.toString()));
    }
  }

  Future<void> handleGetUserDetail(int id) async {
    RequestData resquestData = RequestData(
      query: 'user_detail',
      data: json.encode({
        'user_id': id
      }),
    );

    await _fetchUserDetail(resquestData);
  }

  Future<void> _fetchPortFolioCreated({int page = 1}) async {
    setPortFolioCreatedRes(ApiResponse.loading());
    try {
      RequestData resquestData = RequestData(
        query: 'portfolio_list',
        data: json.encode({
          'page': 1,
          'owner_id': idUser.value,
          'filter': '',
          'sort': ''
        }),
      );

      final List<dynamic> data = await _accessServerRepository.postData(resquestData.toMap());

      if(page == 1) {
        tabData[1]?.assignAll(data);
      } else {
        tabData[1]?.addAll(data);
      }

      setPortFolioCreatedRes(ApiResponse.completed(data));
    } catch (e, s) {
      s.printError();
      setPortFolioCreatedRes(ApiResponse.error(null));
    }
  }

  Future<void> _fetchPortFolioFollow({int page = 1}) async {
    setPortFolioFollowRes(ApiResponse.loading());
    try {
      RequestData resquestData = RequestData(
        query: 'following_portfolio_list',
        data: json.encode({
          'page': page,
          'filter': '',
        }),
      );

      final List<dynamic> data = await _accessServerRepository.postData(resquestData.toMap());

      if(page == 1) {
        tabData[2]?.assignAll(data);
      } else {
        tabData[2]?.addAll(data);
      }

      setPortFolioFollowRes(ApiResponse.completed(data));
    } catch (e, s) {
      s.printError();
      setPortFolioFollowRes(ApiResponse.error(null));
    }
  }
}