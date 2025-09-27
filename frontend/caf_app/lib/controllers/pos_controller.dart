/*import 'package:caf_app/api/api_service.dart';
import 'package:get/get.dart';
import '../models/item.dart';
import '../models/invoice_item.dart';


class POSController extends GetxController {
  var invoiceItems = <InvoiceItem>[].obs;
  var isLoading = false.obs;
  final api = Get.find<ApiService>();


 void addItem(Item item) {
  final existing = invoiceItems.firstWhereOrNull((e) => e.item.id == item.id);
  if (existing != null) {
    existing.quantity += 1;
    existing.total = existing.quantity * existing.price;
    invoiceItems.refresh();
  } else {
    final invoiceItem = InvoiceItem(
      item: item,      // نمرر الـ Item مباشرة
      quantity: 1,
      price: item.price,
    );
    invoiceItems.add(invoiceItem);
  }
}

  void addItemToInvoice(Item item, int quantity, double price) {
    final existing = invoiceItems.firstWhereOrNull((e) => e.item.id == item.id);
    if (existing != null) {
      existing.quantity += quantity;
      existing.total = existing.quantity * existing.price;
      invoiceItems.refresh();
    } else {
      invoiceItems.add(InvoiceItem(item: item, quantity: quantity, price: price));
    }
  }

  void removeItem(InvoiceItem invoiceItem) {
    invoiceItems.remove(invoiceItem);
  }

  double get totalAmount => invoiceItems.fold(0, (sum, e) => sum + e.total);

  Future<void> createInvoice(String? customerName) async {
    try {
      isLoading.value = true;
      final data = {
        'customer_name': customerName,
        'items': invoiceItems.map((e) => e.toJson()).toList(),
      };
      await api.post('sales-invoices', data);
      invoiceItems.clear();
      Get.snackbar('Success', 'Invoice created successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to create invoice');
    } finally {
      isLoading.value = false;
    }
  }
}
*/


import 'package:caf_app/api/api_service.dart';
import 'package:get/get.dart';
import '../models/item.dart';
import '../models/invoice_item.dart';

class POSController extends GetxController {
  var invoiceItems = <InvoiceItem>[].obs;
  var isLoading = false.obs;
  final api = Get.find<ApiService>();

  // 🟢 القسم المحدد (عشان نعرف أي قسم مختار حالياً في الشاشة)
  var selectedCategory = RxnInt();

  void addItem(Item item) {
    final existing = invoiceItems.firstWhereOrNull((e) => e.item.id == item.id);
    if (existing != null) {
      existing.quantity += 1;
      existing.total = existing.quantity * existing.price;
      invoiceItems.refresh();
    } else {
      final invoiceItem = InvoiceItem(
        item: item,
        quantity: 1,
        price: item.price,
      );
      invoiceItems.add(invoiceItem);
    }
  }

  void addItemToInvoice(Item item, int quantity, double price) {
    final existing = invoiceItems.firstWhereOrNull((e) => e.item.id == item.id);
    if (existing != null) {
      existing.quantity += quantity;
      existing.total = existing.quantity * existing.price;
      invoiceItems.refresh();
    } else {
      invoiceItems.add(InvoiceItem(
        item: item,
        quantity: quantity,
        price: price,
      ));
    }
  }

  void removeItem(InvoiceItem invoiceItem) {
    invoiceItems.remove(invoiceItem);
  }

  double get totalAmount => invoiceItems.fold(0, (sum, e) => sum + e.total);

  Future<void> createInvoice(String? customerName) async {
    try {
      isLoading.value = true;
      final data = {
        'customer_name': customerName,
        'items': invoiceItems.map((e) => e.toJson()).toList(),
      };
      await api.post('sales-invoices', data);
      invoiceItems.clear();
      Get.snackbar('Success', 'Invoice created successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to create invoice');
    } finally {
      isLoading.value = false;
    }
  }
}
