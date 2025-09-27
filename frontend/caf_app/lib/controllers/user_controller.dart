import 'package:caf_app/api/api_service.dart';
import 'package:get/get.dart';
import '../models/user.dart';

class UserController extends GetxController {
  var users = <User>[].obs;
  var isLoading = false.obs;
  final api = Get.find<ApiService>();

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  void fetchUsers() async {
    try {
      isLoading.value = true;
      final res = await api.get('users');
      users.value = (res.data as List).map((e) => User.fromJson(e)).toList();
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch users');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addUser(String name, String email, String role, String password) async {
    try {
      isLoading.value = true;
      await api.post('users', {'name': name, 'email': email, 'role': role, 'password': password});
      fetchUsers();
    } catch (e) {
      Get.snackbar('Error', 'Failed to add user');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateUser(int id, String name, String email, String role) async {
    try {
      isLoading.value = true;
      await api.put('users/$id', {'name': name, 'email': email, 'role': role});
      fetchUsers();
    } catch (e) {
      Get.snackbar('Error', 'Failed to update user');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteUser(int id) async {
    try {
      isLoading.value = true;
      await api.delete('users/$id');
      fetchUsers();
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete user');
    } finally {
      isLoading.value = false;
    }
  }
}
