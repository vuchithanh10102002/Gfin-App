import 'package:get/get.dart';
import 'package:gfin/views/%20ranking_views/history_view.dart';
import 'package:gfin/views/%20ranking_views/ranking_views.dart';
import 'package:gfin/views/%20ranking_views/search_view.dart';
import 'package:gfin/views/ai_views/create_category.dart';
import 'package:gfin/views/ai_views/preview_category.dart';
import 'package:gfin/views/category_views/category_edit.dart';
import 'package:gfin/views/category_views/category_info_views.dart';
import 'package:gfin/views/category_views/category_list_views.dart';
import 'package:gfin/views/category_views/notify_list.dart';
import 'package:gfin/views/g_views/g_view_element/history_trans.dart';
import 'package:gfin/views/g_views/g_view_element/ruttien_view.dart';
import 'package:gfin/views/g_views/g_view_element/success_view.dart';
import 'package:gfin/views/g_views/g_view_element/thunhap_detail.dart';
import 'package:gfin/views/g_views/g_view_element/xacnhan_view.dart';
import 'package:gfin/views/g_views/nap_g.dart';
import 'package:gfin/views/g_views/nap_g_check.dart';
import 'package:gfin/views/home_views/main_wrap.dart';
import 'package:gfin/views/login_views/login/login_screen.dart';
import 'package:gfin/views/login_views/password/accuracy_otp_screen.dart';
import 'package:gfin/views/login_views/password/change_password.dart';
import 'package:gfin/views/menu_views/language_list.dart';
import 'package:gfin/views/menu_views/ticket/ticket_view.dart';
import 'package:gfin/views/menu_views/update_password.dart';
import 'package:gfin/views/menu_views/xacthuc/xacthuc_notify.dart';
import 'package:gfin/views/menu_views/xacthuc/xacthuc_view.dart';
import 'package:gfin/views/user_views/edit_email.dart';
import 'package:gfin/views/user_views/edit_user.dart';
import 'package:gfin/views/user_views/user_view.dart';

import '../views/g_views/g_view.dart';
import '../views/login_views/splash/splash_screen.dart';

class Routes {
  static const splashScreen = '/';
  static const login = '/login';
  static const changePassword = '/change-password';
  static const accuracyOTP = '/accuracyOTP';
  static const home = '/home';
  static const rank = '/rank';
  static const search = '/search';
  static const userInfo = '/user-info';
  static const categoryInfo = '/category-info';
  static const category = '/category';
  static const history = '/history';
  static const categoryEdit = '/category-edit';
  static const notify = '/notify';
  static const categoryCreate = '/category-create';
  static const previewCategory = '/category-preview';
  static const gCoin = '/g-view';
  static const napG = '/nap-g';
  static const thunhapDetail = '/thunhap-detail';
  static const historyTrans = '/history-trans';
  static const ruttienView = '/ruttien';
  static const xacnhanView = '/xacnhan';
  static const successView = '/success';
  static const xacthucView = '/xacthuc';
  static const xacthucNotifyView = '/xacthuc-notify';
  static const editUser = '/edit_user';
  static const languageList = '/language-list';
  static const updatePassword = '/update-password';
  static const ticket = '/ticket';
  static const editEmail = '/edit-email';
  static const napGcheck = '/nap-g-check';

  static final routes = [
    GetPage(name: splashScreen, page: () => SplashScreen()),
    GetPage(name: login, page: () => LoginScreen()),
    GetPage(name: changePassword, page: () => ChangePassword()),
    GetPage(name: accuracyOTP, page: () => AccuracyOtpScreen()),
    GetPage(name: rank, page: () => RankingViews()),
    GetPage(name: search, page: () => SearchView()),
    GetPage(name: categoryInfo, page: () => CategoryInfoViews()),
    GetPage(name: userInfo, page: () => UserView()),
    GetPage(name: history, page: () => HistoryView()),
    GetPage(name: category, page: () => CategoryListViews()),
    GetPage(name: categoryEdit, page: () => CategoryEdit()),
    GetPage(name: notify, page: () => NotifyList()),
    GetPage(name: categoryCreate, page: () => CreateCategory()),
    GetPage(name: previewCategory, page: () => PreviewCategory()),
    GetPage(name: gCoin, page: () => GView()),
    GetPage(name: napG, page: () => NapG()),
    GetPage(name: thunhapDetail, page: () => ThunhapDetail()),
    GetPage(name: historyTrans, page: () => HistoryTrans()),
    GetPage(name: ruttienView, page: () => RuttienView()),
    GetPage(name: xacnhanView, page: () => XacnhanView()),
    GetPage(name: successView, page: () => SuccessView()),
    GetPage(name: xacthucView, page: () => XacthucView()),
    GetPage(name: xacthucNotifyView, page: () => XacthucNotify()),
    GetPage(name: editUser, page: () => EditUser()),
    GetPage(name: languageList, page: () => LanguageList()),
    GetPage(name: updatePassword, page: () => UpdatePassword()),
    GetPage(name: ticket, page: () => TicketView()),
    GetPage(name: editEmail, page: () => EditEmail()),
    GetPage(name: napGcheck, page: () => NapGCheck(item: Get.arguments)),
    GetPage(name: home, page: () => MainWrap()),
  ];

}