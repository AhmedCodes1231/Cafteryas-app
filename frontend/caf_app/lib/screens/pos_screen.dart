import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/pos_controller.dart';
import '../controllers/item_controller.dart';
import '../controllers/category_controller.dart';

class POSScreen extends StatelessWidget {
  final POSController posController = Get.put(POSController());
  final ItemController itemController = Get.put(ItemController());
  final CategoryController categoryController = Get.put(CategoryController());

  POSScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("نظام نقاط البيع")),
      body: Row(
        children: [
          // ✅ العمود الأيسر: الأقسام
          Expanded(
            flex: 2,
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text("الأقسام", style: TextStyle(fontSize: 18)),
                ),
                Expanded(
                  child: Obx(
                    () => categoryController.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : ListView.builder(
                            itemCount: categoryController.categories.length,
                            itemBuilder: (context, i) {
                              final cat = categoryController.categories[i];
                              final selected =
                                  posController.selectedCategory.value == cat.id;

                              return ListTile(
                                title: Text(cat.name),
                                selected: selected,
                                selectedTileColor: Colors.blue[100],
                                onTap: () {
                                  posController.selectedCategory.value = cat.id;
                                  itemController.fetchItems(
                                      categoryId: cat.id);
                                },
                              );
                            },
                          ),
                  ),
                ),
              ],
            ),
          ),

          // ✅ العمود الأوسط: الأصناف
          Expanded(
            flex: 5,
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text("الأصناف", style: TextStyle(fontSize: 18)),
                ),
                Expanded(
                  child: Obx(
                    () => itemController.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              childAspectRatio: 1.2,
                            ),
                            itemCount: itemController.items.length,
                            itemBuilder: (context, i) {
                              final item = itemController.items[i];
                              return Card(
                                child: InkWell(
                                  onTap: () => posController.addItem(item),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(item.name,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold)),
                                      Text('السعر: ${item.price}'),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ),
              ],
            ),
          ),

          // ✅ العمود الأيمن: الفاتورة
          Expanded(
            flex: 4,
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text("الفاتورة", style: TextStyle(fontSize: 18)),
                ),
                Expanded(
                  child: Obx(
                    () => SingleChildScrollView(
                      child: DataTable(
                        columns: const [
                          DataColumn(label: Text('الصنف')),
                          DataColumn(label: Text('الكمية')),
                          DataColumn(label: Text('السعر')),
                          DataColumn(label: Text('الإجمالي')),
                          DataColumn(label: Text('حذف')),
                        ],
                        rows: posController.invoiceItems.map((inv) {
                          return DataRow(
                            cells: [
                              DataCell(Text(inv.item.name)),
                              DataCell(Text(inv.quantity.toString())),
                              DataCell(Text(inv.price.toString())),
                              DataCell(Text(inv.total.toString())),
                              DataCell(
                                IconButton(
                                  icon: const Icon(Icons.delete),
                                  onPressed: () =>
                                      posController.removeItem(inv),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
                // ✅ أزرار التحكم
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      ElevatedButton(
                        onPressed: () => posController.invoiceItems.clear(),
                        child: const Text('حذف الكل'),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text('إضافات'),
                      ),
                      const Spacer(),
                      Obx(() => Text(
                          'الإجمالي: ${posController.totalAmount.toStringAsFixed(2)}')),
                      const SizedBox(width: 8),
                      Obx(
                        () => ElevatedButton(
                          onPressed: posController.isLoading.value
                              ? null
                              : () =>
                                  posController.createInvoice("عميل نقدي"),
                          child: posController.isLoading.value
                              ? const CircularProgressIndicator(
                                  color: Colors.white)
                              : const Text('حفظ الفاتورة'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}



/*
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/pos_controller.dart';
import '../controllers/item_controller.dart';
import '../models/item.dart';

class POSScreen extends StatefulWidget {
  const POSScreen({super.key});

  @override
  State<POSScreen> createState() => _POSScreenState();
}

class _POSScreenState extends State<POSScreen> {
  final posController = Get.put(POSController());
  final itemController = Get.put(ItemController());
  Item? selectedItem;
  final quantityCtrl = TextEditingController(text: '1');
  final priceCtrl = TextEditingController(text: '0');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("POS / Create Invoice")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Obx(() => DropdownButton<Item>(
                  value: selectedItem,
                  hint: const Text("Select Item"),
                  items: itemController.items
                      .map((i) => DropdownMenuItem(value: i, child: Text(i.name)))
                      .toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedItem = val;
                      priceCtrl.text = val?.price.toString() ?? '0';
                    });
                  },
                )),
            const SizedBox(height: 8),
            TextField(controller: quantityCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Quantity")),
            const SizedBox(height: 8),
            TextField(controller: priceCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Price")),
            const SizedBox(height: 16),
            ElevatedButton(
                onPressed: () {
                  if (selectedItem != null) {
                    posController.addItemToInvoice(
                        selectedItem!, int.parse(quantityCtrl.text), double.parse(priceCtrl.text));
                  }
                },
                child: const Text("Add to Invoice")),
            const SizedBox(height: 16),
            Expanded(
              child: Obx(() {
                final items = posController.invoiceItems;
                if (items.isEmpty) return const Center(child: Text("No items added"));
                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final inv = items[index];
                    return ListTile(
                      title: Text(inv.item.name),
                      subtitle: Text("Qty: ${inv.quantity}, Price: ${inv.price}, Total: ${inv.total}"),
                      trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => posController.removeItem(inv)),
                    );
                  },
                );
              }),
            ),
            Obx(() => Text("Total: ${posController.totalAmount}", style: const TextStyle(fontSize: 18))),
            const SizedBox(height: 16),
            Obx(() => ElevatedButton(
                  onPressed: posController.isLoading.value
                      ? null
                      : () {
                          posController.createInvoice(null);
                        },
                  child: posController.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Create Invoice"),
                )),
          ],
        ),
      ),
    );
  }
}


*/