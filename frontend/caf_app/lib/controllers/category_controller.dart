import 'package:caf_app/api/api_service.dart';
import 'package:get/get.dart';
import '../models/category.dart';

class CategoryController extends GetxController {
  var categories = <Category>[].obs;
  var isLoading = false.obs;
  final api = Get.find<ApiService>();

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  void fetchCategories() async {
    try {
      isLoading.value = true;
      final res = await api.get('categories');
      categories.value = (res.data['data'] as List).map((e) => Category.fromJson(e)).toList();
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch categories');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addCategory(String name, String? desc) async {
    try {
      isLoading.value = true;
      await api.post('categories', {'name': name, 'description': desc});
      fetchCategories();
    } catch (e) {
      Get.snackbar('Error', 'Failed to add category');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateCategory(int id, String name, String? desc) async {
    try {
      isLoading.value = true;
      await api.put('categories/$id', {'name': name, 'description': desc});
      fetchCategories();
    } catch (e) {
      Get.snackbar('Error', 'Failed to update category');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteCategory(int id) async {
    try {
      isLoading.value = true;
      await api.delete('categories/$id');
      fetchCategories();
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete category');
    } finally {
      isLoading.value = false;
    }
  }
}
