import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/pos_controller.dart';

class InvoicesScreen extends StatelessWidget {
  const InvoicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(POSController());

    return Scaffold(
      appBar: AppBar(title: const Text("Invoices")),
      body: Obx(() {
        if (controller.invoiceItems.isEmpty) {
          return const Center(child: Text("No invoices yet"));
        }
        return ListView.builder(
          itemCount: controller.invoiceItems.length,
          itemBuilder: (context, index) {
            final inv = controller.invoiceItems[index];
            return ListTile(
              title: Text(inv.item.name),
              subtitle: Text("Quantity: ${inv.quantity}, Price: ${inv.price}, Total: ${inv.total}"),
              trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => controller.removeItem(inv)),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          // هنا ممكن تفتح شاشة POS لإضافة فاتورة جديدة
        },
      ),
    );
  }
}
