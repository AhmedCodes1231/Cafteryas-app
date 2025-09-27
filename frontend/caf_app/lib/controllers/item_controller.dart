import 'package:caf_app/api/api_service.dart';
import 'package:get/get.dart';
import '../models/item.dart';


class ItemController extends GetxController {
  var items = <Item>[].obs;
  var isLoading = false.obs;
  final api = Get.find<ApiService>();

  @override
  void onInit() {
    super.onInit();
    fetchItems();
  }

  void fetchItems({int? categoryId}) async {
    try {
      isLoading.value = true;
      final res = await api.get('items');
      items.value = (res.data['data'] as List).map((e) => Item.fromJson(e)).toList();
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch items');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addItem(String name, int categoryId, double price, int stock) async {
    try {
      isLoading.value = true;
      await api.post('items', {
        'name': name,
        'category_id': categoryId,
        'price': price,
        'stock': stock,
      });
      fetchItems();
    } catch (e) {
      Get.snackbar('Error', 'Failed to add item');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateItem(int id, String name, int categoryId, double price, int stock) async {
    try {
      isLoading.value = true;
      await api.put('items/$id', {
        'name': name,
        'category_id': categoryId,
        'price': price,
        'stock': stock,
      });
      fetchItems();
    } catch (e) {
      Get.snackbar('Error', 'Failed to update item');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteItem(int id) async {
    try {
      isLoading.value = true;
      await api.delete('items/$id');
      fetchItems();
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete item');
    } finally {
      isLoading.value = false;
    }
  }
}
