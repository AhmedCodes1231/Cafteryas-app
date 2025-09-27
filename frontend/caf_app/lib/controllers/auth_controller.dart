/*
import 'package:caf_app/api/api_service.dart';
import 'package:get/get.dart';
import '../models/user.dart';

class AuthController extends GetxController {
  var currentUser = Rxn<User>();
  var isLoading = false.obs;
  final api = Get.find<ApiService>();

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      final res = await api.post('login', {'email': email, 'password': password});
      currentUser.value = User.fromJson(res.data['user']);
      api.token = res.data['token']; // حفظ التوكن لاستخدامه في كل الطلبات
    } catch (e) {
      Get.snackbar('Error', 'Login failed');
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    api.token = null;
    currentUser.value = null;
    Get.offAllNamed('/login');
  }
}*/



import 'package:caf_app/api/api_service.dart';
import 'package:get/get.dart';
import '../models/user.dart';
import 'package:dio/dio.dart' as dio;

class AuthController extends GetxController {
  var currentUser = Rxn<User>();
  var isLoading = false.obs;
  final api = Get.find<ApiService>();

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      final res = await api.post('login', {'email': email, 'password': password});
      currentUser.value = User.fromJson(res.data['user']);
      api.token = res.data['token']; // حفظ التوكن
      Get.offAllNamed('/home'); // الانتقال للشاشة الرئيسية
    } on dio.DioException catch (e) {
      final msg = e.response?.data['message'] ?? e.message;
      Get.snackbar('Error', msg);
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    api.token = null;
    currentUser.value = null;
    Get.offAllNamed('/login');
  }
}

/*
import 'package:caf_app/api/api_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/user.dart';
import 'package:dio/dio.dart' as dio;

class AuthController extends GetxController {
  var currentUser = Rxn<User>();
  var isLoading = false.obs;
  final api = Get.find<ApiService>();
  final box = GetStorage(); // لتخزين التوكن بشكل دائم

  @override
  void onInit() {
    super.onInit();
    _loadToken();
  }

  void _loadToken() {
    final savedToken = box.read('token');
    if (savedToken != null) {
      api.token = savedToken;
      // هنا يمكنك استدعاء API لجلب بيانات المستخدم الحالي إذا أردت
    }
  }

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      final res = await api.post('login', {'email': email, 'password': password});
      
      currentUser.value = User.fromJson(res.data['user']);
      api.token = res.data['token'];

      // حفظ التوكن بشكل دائم
      await box.write('token', res.data['token']);

      Get.offAllNamed('/home'); // الانتقال للشاشة الرئيسية
    } on dio.DioException catch (e) {
      final msg = e.response?.data['message'] ?? e.message;
      Get.snackbar('Error', msg);
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    api.token = null;
    currentUser.value = null;
    box.remove('token'); // حذف التوكن عند تسجيل الخروج
    Get.offAllNamed('/login');
  }
}*/
