import 'package:get/get.dart';
import '../screens/login_screen.dart';
import '../screens/home_screen.dart';
import '../screens/control_screen.dart';
import '../screens/categories_screen.dart';
import '../screens/category_form_screen.dart';
import '../screens/items_screen.dart';
import '../screens/item_form_screen.dart';
import '../screens/invoice_screen.dart';
import '../screens/pos_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/users_screen.dart';
import '../screens/user_form_screen.dart';

part 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: Routes.login, page: () => LoginScreen()),
    GetPage(name: Routes.home, page: () => HomeScreen()),
    GetPage(name: Routes.control, page: () => const ControlScreen()),
    GetPage(name: Routes.categories, page: () => const CategoriesScreen()),
    GetPage(name: Routes.categoryForm, page: () => const CategoryFormScreen()),
    GetPage(name: Routes.items, page: () => const ItemsScreen()),
    GetPage(name: Routes.itemForm, page: () => const ItemFormScreen()),
    GetPage(name: Routes.invoices, page: () => const InvoicesScreen()),
    GetPage(name: Routes.POS, page: () => POSScreen()),
    GetPage(name: Routes.settings, page: () => const SettingsScreen()),
    GetPage(name: Routes.users, page: () => const UsersScreen()),
    GetPage(name: Routes.userForm, page: () => const UserFormScreen()),
  ];
}
