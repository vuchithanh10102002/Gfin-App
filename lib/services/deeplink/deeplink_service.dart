import 'package:get/get.dart';
import 'package:app_links/app_links.dart';
import 'dart:async';

import '../../app/routes.dart';
import '../../controllers/app_controllers/user_controller.dart';
import '../../controllers/home_controllers/category_controllers/category_controller.dart';
import '../../database/table/token_table.dart';

class DeepLinkService extends GetxService {
  static DeepLinkService get instance => Get.find<DeepLinkService>();

  final AppLinks _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;

  // Thêm flag để tránh xử lý duplicate
  bool _isHandlingDeepLink = false;
  String? _lastProcessedLink;

  @override
  Future<void> onInit() async {
    super.onInit();
    await initDeepLinks();
  }

  Future<void> initDeepLinks() async {
    try {
      final initialUri = await _appLinks.getInitialAppLink();
      if (initialUri != null) {
        await _handleDeepLink(initialUri, isInitial: true);
      }

      _linkSubscription = _appLinks.allUriLinkStream.listen(
            (Uri uri) async {
          // Tránh xử lý link duplicate
          final currentLink = uri.toString();
          if (_lastProcessedLink == currentLink && _isHandlingDeepLink) {
            return;
          }

          await _handleDeepLink(uri, isInitial: false);
        },
        onError: (err) {
          print('Deep link error: $err');
          _isHandlingDeepLink = false;
        },
      );
    } catch (e) {
      print('Failed to initialize deep links: $e');
      _isHandlingDeepLink = false;
    }
  }

  Future<void> _handleDeepLink(Uri uri, {bool isInitial = false}) async {
    if (_isHandlingDeepLink) return;

    _isHandlingDeepLink = true;
    _lastProcessedLink = uri.toString();

    try {
      // Check authentication
      final token = await TokensTable.getToken();

      if (token?.is_login == null) {
        Get.offAllNamed(Routes.splashScreen);
        return;
      }

      final path = uri.path;
      final queryParams = uri.queryParameters;

      // Route handling
      switch (path) {
        case '/category-info':
          await _handleCategoryInfo(queryParams);
          break;


        case '/user-info':
          UserController userController = Get.put(UserController());
          final portfolioId = queryParams['id'];
          await userController.handleGetUserDetail(int.parse(portfolioId!));
          userController.idUser.value = int.parse(portfolioId);
          userController.loadData();

          // Get.toNamed('user-info', arguments: {
          //   'isAdmin': false,
          //   'userId': int.parse(portfolioId),
          // });
          break;

        default:
        // Sử dụng toNamed thay vì offAllNamed để tránh clear stack
          Get.toNamed('/home');
          break;
      }
    } catch (e) {
      print('Error handling deep link: $e');
      Get.offAllNamed('/home');
    } finally {
      _isHandlingDeepLink = false;
      // Clear last processed link sau một khoảng thời gian
      Timer(Duration(seconds: 2), () {
        _lastProcessedLink = null;
      });
    }
  }

  Future<void> _handleCategoryInfo(Map<String, String> queryParams) async {
    final token = await TokensTable.getToken();

    if (token == null) {
      return;
    }

    final portfolioId = queryParams['id'];

    if (portfolioId == null || portfolioId.isEmpty) {
      Get.offAllNamed('/home');
      return;
    }

    try {
      final portfolioIdInt = int.parse(portfolioId);
      CategoryController categoryController = Get.put(CategoryController());
      await categoryController.handleGetItemPortFolio(portfolioIdInt);

    } catch (e) {
      print('Error handling category info: $e');
      Get.offAllNamed('/home');
    }
  }

  @override
  void onClose() {
    _linkSubscription?.cancel();
    _isHandlingDeepLink = false;
    _lastProcessedLink = null;
    super.onClose();
  }
}

// Extension để có thể access service dễ dàng
extension DeepLinkExtension on GetInterface {
  DeepLinkService get deepLink => DeepLinkService.instance;
}