import 'package:caf_app/controllers/pos_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/category_controller.dart';
import '../controllers/item_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final categoryController = Get.put(CategoryController());
  final itemController = Get.put(ItemController());
  final posController = Get.put(POSController());
  
  String? get customerName => null;


  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    categoryController.fetchCategories();
  }

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text("مرحبا ${authController.currentUser.value?.name ?? ''}")),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: "التصنيفات"),
            Tab(text: "المنتجات"),
            Tab(text: "الفاتورة"),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authController.logout(),
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // ✅ التصنيفات
          Obx(() => categoryController.isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                  itemCount: categoryController.categories.length,
                  itemBuilder: (context, index) {
                    final cat = categoryController.categories[index];
                    return ListTile(
                      title: Text(cat.name),
                      onTap: () {
                        itemController.fetchItems(categoryId: cat.id);
                        _tabController.index = 1;
                      },
                    );
                  },
                )),

          // ✅ المنتجات
          Obx(() => itemController.isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, childAspectRatio: 1.5,
                  ),
                  itemCount: itemController.items.length,
                  itemBuilder: (context, index) {
                    final item = itemController.items[index];
                    return Card(
                      child: InkWell(
                        onTap: () {
                          posController.addItem(item);
                          _tabController.index = 2;
                        },
                        child: Center(child: Text(item.name)),
                      ),
                    );
                  },
                )),

          // ✅ الفاتورة
          Obx(() => Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: posController.invoiceItems.length,
                      itemBuilder: (context, index) {
                        final invItem = posController.invoiceItems[index];
                        return ListTile(
                          title: Text(invItem.item.name),
                          subtitle: Text("x${invItem.quantity} = ${invItem.total}"),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete),
                           onPressed: () => posController.removeItem(invItem),
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        Text("الإجمالي: ${posController.totalAmount}"),
                        const SizedBox(height: 10),
                       ElevatedButton(
  onPressed: () => posController.createInvoice(customerName),
  child: const Text("إنشاء الفاتورة"),
),

                      ],
                    ),
                  ),
                ],
              )),
        ],
      ),
    );
  }
}
