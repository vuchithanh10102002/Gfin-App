import 'dart:convert';

import 'package:get/get.dart';
import 'package:gfin/controllers/app_controllers/user_controller.dart';
import 'package:gfin/controllers/login_views_controller/login/loginController.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart' hide User;

import '../../../models/login/request_data.dart';
import '../../../models/table/user.dart';
import '../../../services/repository/access_server_repository.dart';


class LoginGoogleController extends GetxController {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: <String>[
      'email',
      'profile',
    ],
  );

  final FirebaseAuth _auth = FirebaseAuth.instance;

  final Rx<User?> userData = Rx<User?>(null);
  final RxBool checking = true.obs;

  final AccessServerRepository _accessServerRepository = AccessServerRepository();
  final LoginController loginController = Get.put(LoginController());

  Future<void> login() async {
    try {
      final GoogleSignInAccount? googleAccount = await _googleSignIn.signIn();

      if (googleAccount == null) {
        checking.value = false;
        return;
      }

      final GoogleSignInAuthentication googleAuth = await googleAccount.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential =
      await _auth.signInWithCredential(credential);

      final firebaseUser = userCredential.user;

      if (firebaseUser != null) {
        RequestData requestData = RequestData(
          query: 'social_login',
          data: jsonEncode({
            'email': firebaseUser.email,
            'fullname': firebaseUser.displayName,
            'reference_id': firebaseUser.uid,
            'login_type': 'google',
            'photo_url': firebaseUser.photoURL,
          }),
        );

        await loginController.fetchTokenLogin(requestData);
      }

      checking.value = false;

    } catch (e) {
      print('Lỗi đăng nhập Google/Firebase: $e');
      checking.value = false;
      // Xử lý lỗi (hiển thị snackbar, dialog...)
    }
  }

  Future<void> checkIfIsLogged() async {
    try {
      // Kiểm tra Firebase Auth state
      final firebaseUser = _auth.currentUser;

      if (firebaseUser != null) {
        print('User đã đăng nhập Firebase: ${firebaseUser.email}');
        // userData.value = ... convert Firebase user to your User model
      } else {
        // Thử silent sign-in
        final GoogleSignInAccount? googleAccount =
        await _googleSignIn.signInSilently();

        if (googleAccount != null) {
          // Nếu có Google account, đăng nhập lại Firebase
          await login();
        }
      }

    } catch (e) {
      print('Lỗi kiểm tra đăng nhập: $e');
    } finally {
      checking.value = false;
    }
  }

  Future<void> logout() async {
    try {
      // Đăng xuất cả Google và Firebase
      await Future.wait([
        _googleSignIn.signOut(),
        _auth.signOut(),
      ]);
      userData.value = null;
    } catch (e) {
      print('Lỗi đăng xuất: $e');
    }
  }

  User toMapUser(GoogleSignInAccount account) {
    return User(
      id: 1,
      fullname: account.displayName ?? '',
      email: account.email,
      avatar: account.photoUrl ?? '',
      phone: '',
      level: 0,
      id_card_confirmed: 0,
      g_points: 0,
      total_followers: 0,
      total_followed: 0,
      avg_profit_loss: 0,
      avg_profit_loss_txt: '',
    );
  }

  @override
  void onInit() {
    super.onInit();
    checkIfIsLogged();
  }
}