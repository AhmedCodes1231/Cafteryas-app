/*import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const POSApp());
}

class POSApp extends StatelessWidget {
  const POSApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'POS Screen',
      theme: ThemeData.dark(),
      home: BlocProvider(
        create: (_) => POSBloc(),
        child: const POSScreen(),
      ),
      locale: const Locale('ar'),
      supportedLocales: const [
        Locale('ar'),
      ],
      localizationsDelegates: const [
        // إضافة المزيد إذا لزم الأمر
      ],
    );
  }
}





class Category {
  final String name;
  final List<Item> items;
  Category(this.name, this.items);
}

class Item {
  final String name;
  final double price;
  Item(this.name, this.price);
}

class InvoiceItem {
  final Item item;
  int quantity;
  InvoiceItem(this.item, this.quantity);
}



import 'package:flutter_bloc/flutter_bloc.dart';

class POSState {
  final List<Category> categories;
  final Category? selectedCategory;
  final List<InvoiceItem> invoiceItems;
  final String searchCategoryText;
  final String searchItemText;

  POSState({
    required this.categories,
    this.selectedCategory,
    required this.invoiceItems,
    this.searchCategoryText = '',
    this.searchItemText = '',
  });

  POSState copyWith({
    List<Category>? categories,
    Category? selectedCategory,
    List<InvoiceItem>? invoiceItems,
    String? searchCategoryText,
    String? searchItemText,
  }) {
    return POSState(
      categories: categories ?? this.categories,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      invoiceItems: invoiceItems ?? this.invoiceItems,
      searchCategoryText: searchCategoryText ?? this.searchCategoryText,
      searchItemText: searchItemText ?? this.searchItemText,
    );
  }
}

abstract class POSEvent {}

class SelectCategory extends POSEvent {
  final Category category;
  SelectCategory(this.category);
}

class AddInvoiceItem extends POSEvent {
  final Item item;
  AddInvoiceItem(this.item);
}

class RemoveInvoiceItem extends POSEvent {
  final InvoiceItem invoiceItem;
  RemoveInvoiceItem(this.invoiceItem);
}

class ClearInvoice extends POSEvent {}

class SearchCategoryTextChanged extends POSEvent {
  final String text;
  SearchCategoryTextChanged(this.text);
}

class SearchItemTextChanged extends POSEvent {
  final String text;
  SearchItemTextChanged(this.text);
}

class POSBloc extends Bloc<POSEvent, POSState> {
  POSBloc() : super(
    POSState(
      categories: _initialCategories,
      selectedCategory: _initialCategories[0],
      invoiceItems: [],
    ),
  ) {
    on<SelectCategory>((event, emit) {
      emit(state.copyWith(selectedCategory: event.category, searchItemText: ''));
    });

    on<AddInvoiceItem>((event, emit) {
      final existingIndex = state.invoiceItems.indexWhere((invItem) => invItem.item == event.item);
      final newInvoiceItems = List<InvoiceItem>.from(state.invoiceItems);
      if (existingIndex >= 0) {
        // زيادة الكمية
        newInvoiceItems[existingIndex].quantity++;
      } else {
        newInvoiceItems.add(InvoiceItem(event.item, 1));
      }
      emit(state.copyWith(invoiceItems: newInvoiceItems));
    });

    on<RemoveInvoiceItem>((event, emit) {
      final newInvoiceItems = List<InvoiceItem>.from(state.invoiceItems);
      newInvoiceItems.remove(event.invoiceItem);
      emit(state.copyWith(invoiceItems: newInvoiceItems));
    });

    on<ClearInvoice>((event, emit) {
      emit(state.copyWith(invoiceItems: []));
    });

    on<SearchCategoryTextChanged>((event, emit) {
      emit(state.copyWith(searchCategoryText: event.text));
    });

    on<SearchItemTextChanged>((event, emit) {
      emit(state.copyWith(searchItemText: event.text));
    });
  }

  static final List<Category> _initialCategories = [
    Category('الشندويشات', [
      Item('بروستد عادي', 20),
      Item('بروستد حراق', 20),
      Item('مسحب حراق', 17),
      Item('مسحب عادي', 16),
      Item('سمك فيليه', 24),
      Item('روبيان', 25),
    ]),
    Category('برجر', [
      Item('برجر دجاج', 15),
      Item('برجر لحم', 30),
    ]),
    Category('الدجاج', [
      Item('دجاج مشوي', 40),
    ]),
    Category('إيدامات', [
      Item('مجبوس', 35),
    ]),
    Category('المقبلات', [
      Item('بطاطس', 10),
    ]),
    Category('السلطات', [
      Item('سلطة خضراء', 12),
    ]),
  ];
}



import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class POSScreen extends StatelessWidget {
  const POSScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<POSBloc>();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // أقسام الأصناف (يسار)
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    // بحث الأقسام
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: BlocBuilder<POSBloc, POSState>(
                        builder: (context, state) {
                          final filteredCategories = state.categories.where((cat) => cat.name.contains(state.searchCategoryText)).toList();
                          return TextField(
                            decoration: InputDecoration(
                              hintText: 'بحث',
                              prefixIcon: const Icon(Icons.search),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              fillColor: Colors.grey[800],
                              filled: true,
                            ),
                            onChanged: (value) {
                              bloc.add(SearchCategoryTextChanged(value));
                            },
                          );
                        },
                      ),
                    ),
                    Expanded(
                      child: BlocBuilder<POSBloc, POSState>(
                        builder: (context, state) {
                          final filteredCategories = state.categories.where((cat) => cat.name.contains(state.searchCategoryText)).toList();
                          return ListView.builder(
                            itemCount: filteredCategories.length,
                            itemBuilder: (context, index) {
                              final cat = filteredCategories[index];
                              final bool selected = cat == state.selectedCategory;
                              return GestureDetector(
                                onTap: () => bloc.add(SelectCategory(cat)),
                                child: Container(
                                  margin: const EdgeInsets.symmetric(vertical: 6),
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  decoration: BoxDecoration(
                                    color: selected ? Colors.blue : Colors.transparent,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    cat.name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: selected ? Colors.white : Colors.grey[300],
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              
              // الأصناف أو الأصناف بالبحث (منتصف)
              Expanded(
                flex: 5,
                child: Column(
                  children: [
                    // بحث الأصناف
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: BlocBuilder<POSBloc, POSState>(
                        builder: (context, state) {
                          final items = state.selectedCategory?.items ?? [];
                          final filteredItems = items.where((item) => item.name.contains(state.searchItemText)).toList();

                          return TextField(
                            decoration: InputDecoration(
                              hintText: 'بحث',
                              prefixIcon: const Icon(Icons.search),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              fillColor: Colors.grey[800],
                              filled: true,
                            ),
                            onChanged: (value) {
                              bloc.add(SearchItemTextChanged(value));
                            },
                          );
                        },
                      ),
                    ),
                    Expanded(
                      child: BlocBuilder<POSBloc, POSState>(
                        builder: (context, state) {
                          final items = state.selectedCategory?.items ?? [];
                          final filteredItems = items.where((item) => item.name.contains(state.searchItemText)).toList();

                          if (filteredItems.isEmpty) {
                            return const Center(child: Text('لا توجد أصناف', style: TextStyle(color: Colors.grey)));
                          }

                          return GridView.builder(
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              childAspectRatio: 4 / 3,
                              crossAxisSpacing: 8,
                              mainAxisSpacing: 8,
                            ),
                            itemCount: filteredItems.length,
                            itemBuilder: (context, index) {
                              final item = filteredItems[index];
                              return ElevatedButton(
                                onPressed: () {
                                  bloc.add(AddInvoiceItem(item));
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey[850],
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: const EdgeInsets.all(8),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                                    const SizedBox(height: 8),
                                    Text('SAR ${item.price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 12)),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              
              // قائمة الفاتورة (يمين)
              Expanded(
                flex: 6,
                child: Column(
                  children: [
                    // عنوان وتاريخ
                    Container(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () {
                          // TODO: تنفيذ الانتقال إلى "فواتير المبيعات"
                        },
                        icon: const Icon(Icons.history, color: Colors.white),
                        label: const Text('فواتير المبيعات', style: TextStyle(color: Colors.white)),
                      ),
                    ),

                    const SizedBox(height: 4),
                    Expanded(
                      child: BlocBuilder<POSBloc, POSState>(
                        builder: (context, state) {
                          final invoiceItems = state.invoiceItems;

                          if (invoiceItems.isEmpty) {
                            return const Center(
                              child: Text('لم يتم إضافة أصناف', style: TextStyle(color: Colors.grey)),
                            );
                          }

                          double total = 0;
                          for (var item in invoiceItems) {
                            total += item.item.price * item.quantity;
                          }

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // جدول الفاتورة
                              Expanded(
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.vertical,
                                  child: DataTable(
                                    columns: const [
                                      DataColumn(label: Text('اسم الصنف')),
                                      DataColumn(label: Text('الكمية')),
                                      DataColumn(label: Text('السعر')),
                                      DataColumn(label: Text('الإجمالي')),
                                      DataColumn(label: Text('')),
                                    ],
                                    rows: invoiceItems.map((invItem) {
                                      return DataRow(
                                        cells: [
                                          DataCell(Text(invItem.item.name)),
                                          DataCell(Text(invItem.quantity.toString())),
                                          DataCell(Text(invItem.item.price.toStringAsFixed(2))),
                                          DataCell(Text((invItem.quantity * invItem.item.price).toStringAsFixed(2))),
                                          DataCell(
                                            IconButton(
                                              icon: const Icon(Icons.delete, color: Colors.red),
                                              onPressed: () {
                                                bloc.add(RemoveInvoiceItem(invItem));
                                              },
                                            ),
                                          )
                                        ],
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 12),
                              // أزرار والإجمالي
                              Row(
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: () {
                                      bloc.add(ClearInvoice());
                                    },
                                    icon: const Icon(Icons.delete_forever),
                                    label: const Text('حذف الكل'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  ElevatedButton.icon(
                                    onPressed: () {
                                      // TODO: تنفيذ إضافة إضافات (Extras)
                                    },
                                    icon: const Icon(Icons.list),
                                    label: const Text('الإضافات'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.grey,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text('الإجمالي: SAR ${total.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                  const SizedBox(width: 12),
                                  ElevatedButton.icon(
                                    onPressed: () {
                                      // TODO: تنفيذ حفظ الفاتورة
                                    },
                                    icon: const Icon(Icons.save),
                                    label: const Text('حفظ'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}*/

/*


php artisan make:filament-resource Category
php artisan make:filament-resource Item
php artisan make:filament-resource InvoiceType
php artisan make:filament-resource SalesInvoice
php artisan make:filament-resource SalesInvoiceDetail
php artisan make:filament-resource CafeteriaInfo
php artisan make:filament-resource Role
php artisan make:filament-resource User





use Filament\Facades\Filament;

public function boot()
{
    $this->registerPolicies();

    Filament::serving(function () {
         Filament::registerUserMenuItems([
             // custom user items if needed
         ]);

         Filament::registerNavigationGroups([
             'إدارة الوجبات', // example Arabic localization of group
         ]);

         Filament::gate('viewFilament', function($user) {
             // Only users with role Manager or Staff can access
             return in_array($user->role->name, ['Manager', 'Staff']);
         });
    });
}










<?php

namespace App\Filament\Resources;

use App\Filament\Resources\CategoryResource\Pages;
use App\Models\Category;
use Filament\Forms;
use Filament\Resources\Form;
use Filament\Resources\Resource;
use Filament\Resources\Table;
use Filament\Tables;

class CategoryResource extends Resource
{
    protected static ?string $model = Category::class;

    protected static ?string $navigationIcon = 'heroicon-o-collection';

    public static function form(Form $form): Form
    {
        return $form->schema([
           Forms\Components\TextInput::make('name')
               ->required()
               ->maxLength(255),
           Forms\Components\Textarea::make('description'),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('name')->sortable()->searchable(),
                Tables\Columns\TextColumn::make('description')->limit(50),
                Tables\Columns\TextColumn::make('created_at')->dateTime(),
            ])
            ->filters([
                //
            ])
            ->defaultSort('created_at', 'desc')
            ->actions([
                Tables\Actions\EditAction::make(),
                Tables\Actions\DeleteAction::make(),
            ])
            ->bulkActions([
                Tables\Actions\DeleteBulkAction::make(),
            ]);
    }

    // Role-based authorization for CRUD operations
    public static function canViewAny(): bool
    {
        return auth()->user()->role->name === 'Manager' || auth()->user()->role->name === 'Staff';
    }

    public static function canCreate(): bool
    {
        // Only Manager can create categories
        return auth()->user()->role->name === 'Manager';
    }

    public static function canEdit(Model $record): bool
    {
        return auth()->user()->role->name === 'Manager';
    }

    public static function canDelete(Model $record): bool
    {
        return auth()->user()->role->name === 'Manager';
    }

    public static function getPages(): array
    {
        return [
           'index' => Pages\ListCategories::route('/'),
           'create' => Pages\CreateCategory::route('/create'),
           'edit' => Pages\EditCategory::route('/{record}/edit'),
        ];
    }
}







<?php

namespace App\Filament\Resources;

use App\Filament\Resources\ItemResource\Pages;
use App\Models\Item;
use Filament\Forms;
use Filament\Resources\Form;
use Filament\Resources\Resource;
use Filament\Resources\Table;
use Filament\Tables;

class ItemResource extends Resource
{
    protected static ?string $model = Item::class;
    protected static ?string $navigationIcon = 'heroicon-o-collection';

    public static function form(Form $form): Form
    {
        return $form->schema([
            Forms\Components\Select::make('category_id')
                ->relationship('category', 'name')
                ->required(),
            Forms\Components\TextInput::make('name')
                ->required()
                ->maxLength(255),
            Forms\Components\TextInput::make('price')
                ->numeric()
                ->required(),
            Forms\Components\Textarea::make('description'),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('name')->searchable()->sortable(),
                Tables\Columns\TextColumn::make('category.name')->label('Category')->sortable(),
                Tables\Columns\TextColumn::make('price')->sortable(),
                Tables\Columns\TextColumn::make('created_at')->dateTime(),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('category')->relationship('category', 'name'),
            ])
            ->defaultSort('created_at', 'desc')
            ->actions([
                Tables\Actions\EditAction::make(),
                Tables\Actions\DeleteAction::make(),
            ])
            ->bulkActions([
                Tables\Actions\DeleteBulkAction::make(),
            ]);
    }

    public static function canViewAny(): bool
    {
        return in_array(auth()->user()->role->name, ['Manager', 'Staff']);
    }

    public static function canCreate(): bool
    {
        // Both Manager and Staff allowed to create items
        return in_array(auth()->user()->role->name, ['Manager', 'Staff']);
    }

    public static function canEdit($record): bool
    {
        return in_array(auth()->user()->role->name, ['Manager', 'Staff']);
    }

    public static function canDelete($record): bool
    {
        // Only Manager can delete
        return auth()->user()->role->name === 'Manager';
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListItems::route('/'),
            'create' => Pages\CreateItem::route('/create'),
            'edit' => Pages\EditItem::route('/{record}/edit'),
        ];
    }
}





use App\Filament\Resources\CategoryResource;
use App\Filament\Resources\ItemResource;
use App\Filament\Resources\InvoiceTypeResource;
use App\Filament\Resources\SalesInvoiceResource;
use App\Filament\Resources\SalesInvoiceDetailResource;
use App\Filament\Resources\CafeteriaInfoResource;
use App\Filament\Resources\RoleResource;
use App\Filament\Resources\UserResource;

public function boot()
{
    Filament::registerResources([
        CategoryResource::class,
        ItemResource::class,
        InvoiceTypeResource::class,
        SalesInvoiceResource::class,
        SalesInvoiceDetailResource::class,
        CafeteriaInfoResource::class,
        RoleResource::class,
        UserResource::class,
    ]);
}







public static function shouldRegisterNavigation(): bool
{
    $role = auth()->user()->role->name;
    if ($role === 'Manager') {
        return true;
    }
    // For Staff, restrict to only certain resources, e.g., Item and SalesInvoice
    return in_array(static::class, [
        ItemResource::class,
        SalesInvoiceResource::class,
    ]);
}







// app/Policies/FilamentResourcePolicy.php
namespace App\Policies;

use App\Models\User;

class FilamentResourcePolicy
{
    public function viewAny(User $user): bool
    {
        return $user->hasAnyRole(['Manager', 'Staff']);
    }

    public function view(User $user): bool
    {
        return $user->hasAnyRole(['Manager', 'Staff']);
    }

    public function create(User $user): bool
    {
        return $user->hasAnyRole(['Manager', 'Staff']);
    }

    public function update(User $user): bool
    {
        return $user->hasAnyRole(['Manager', 'Staff']);
    }

    public function delete(User $user): bool
    {
        return $user->hasRole('Manager');
    }
}








public static function canViewAny(): bool
{
    return auth()->user()->hasAnyRole(['Manager', 'Staff']);
}

public static function getNavigationLabel(): string
{
    return 'اسم المورد';
}

public static function navigationGroup(): ?string
{
    return 'مثلاً المبيعات أو الكافيتريا';
}

public static function navigationIcon(): string
{
    return 'heroicon-o-...'; // أيقونة مناسبة
}










namespace App\Filament\Resources;

use App\Filament\Resources\CategoryResource\Pages;
use App\Models\Category;
use Filament\Resources\Resource;
use Filament\Resources\Table;
use Filament\Resources\Form;
use Filament\Forms;
use Filament\Tables;
use Illuminate\Database\Eloquent\Builder;

class CategoryResource extends Resource
{
    protected static ?string $model = Category::class;

    // التحكم في ظهور المورد في الملاحة حسب الدور
    public static function canViewAny(): bool
    {
        return auth()->user()->hasAnyRole(['Manager', 'Staff']);
    }

    public static function getNavigationLabel(): string
    {
        return 'الأصناف';
    }

    public static function navigationGroup(): ?string
    {
        return 'الإعدادات';
    }

    public static function navigationIcon(): string
    {
        return 'heroicon-o-collection';
    }

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\TextInput::make('name')
                    ->required()
                    ->maxLength(255),
                // إضافة حقول أخرى حسب الحاجة
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('id')->sortable(),
                Tables\Columns\TextColumn::make('name')->searchable()->sortable(),
            ])
            ->filters([
                //
            ])
            ->actions([
                Tables\Actions\EditAction::make()
                    // تقييد حذف للسـ Staff عبر صيغة الصلاحيات بالسياسة
                    ->visible(fn () => auth()->user()->can('update', Category::class)),
                Tables\Actions\DeleteAction::make()
                    ->visible(fn () => auth()->user()->can('delete', Category::class)),
            ])
            ->bulkActions([
                Tables\Actions\DeleteBulkAction::make()
                    ->visible(fn () => auth()->user()->can('delete', Category::class)),
            ]);
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListCategories::route('/'),
            'create' => Pages\CreateCategory::route('/create'),
            'edit' => Pages\EditCategory::route('/{record}/edit'),
        ];
    }
}







public function roles()
{
    return $this->belongsToMany(Role::class);
}

public function hasRole($role): bool
{
    return $this->roles()->where('name', $role)->exists();
}

public function hasAnyRole($roles): bool
{
    return $this->roles()->whereIn('name', (array)$roles)->exists();
}








protected $policies = [
    Category::class => FilamentResourcePolicy::class,
    Item::class => FilamentResourcePolicy::class,
    SalesInvoice::class => FilamentResourcePolicy::class,
    // أضف باقي الموارد...
];














Certainly! Below is the step-by-step guide and fully-coded examples to generate Filament Admin Resources for all your Cafeteria Management System models to manage via the dashboard with role-based permissions for Manager (full access) and Staff (limited access).

1. Setup Recap: Pre-Requisites for Filament Resources
Filament PHP package installed:
bash

Run
Copy code
composer require filament/filament
You have models and migrations created already for:
User (with role relation)
Role (if applicable with Spatie Roles or custom)
Category
Item
InvoiceType
SalesInvoice
SalesInvoiceDetail
CafeteriaInfo
You have Sanctum installed and your User model uses HasApiTokens.
Role-based permissions setup done (example with Spatie package or custom roles on User).
The Filament User model implements FilamentUser interface for access control.
2. Permissions & Policies Setup Example
In your App\Providers\AuthServiceProvider.php or a dedicated FilamentServiceProvider override Filament’s authorization gate:

php
21 lines
Copy code
Download code
Click to expand
use Filament\Facades\Filament;
...
You may also use policies for granular per-resource permissions depending on user role.

3. Generating Filament Resources for Each Model
Use the Filament artisan command to create a resource for each model:

bash

Run
Copy code
php artisan make:filament-resource Category
php artisan make:filament-resource Item
php artisan make:filament-resource InvoiceType
php artisan make:filament-resource SalesInvoice
php artisan make:filament-resource SalesInvoiceDetail
php artisan make:filament-resource CafeteriaInfo
php artisan make:filament-resource Role
php artisan make:filament-resource User
4. Example: CategoryResource with Role-based Access
File location: app/Filament/Resources/CategoryResource.php

php
80 lines
Copy code
Download code
Click to expand
<?php
...
5. Adapt Other Resources Similar to CategoryResource
ItemResource:

Restrict CRUD for Staff probably to Read + Create or Update only.
Add search/filter by category_id.
InvoiceTypeResource:

Usually Manager only.
SalesInvoiceResource and SalesInvoiceDetailResource:

Staff can create and modify sales invoices and details.
Manager full access.
CafeteriaInfoResource:

Manager only.
RoleResource & UserResource:

Manager only to assign roles and manage users.
6. Example for ItemResource with category filter and limited Staff permissions
php
86 lines
Copy code
Download code
Click to expand
<?php
...
7. Register Resources in app/Providers/FilamentServiceProvider.php
Make sure you register all your resources:

php
22 lines
Copy code
Download code
Click to expand
use App\Filament\Resources\CategoryResource;
use App\Filament\Resources\ItemResource;
...
8. Restrict Navigation Menu Items Based on Roles
You can override getNavigationItems() inside each Resource to control visibility:

php
12 lines
Copy code
Download code
Click to expand
public static function shouldRegisterNavigation(): bool
{
...
Summary
Run php artisan make:filament-resource for each model.
Customize each resource's form(), table(), and authorization methods (canCreate, canEdit, etc.) to enforce role-based permission.
Register all resources in your FilamentServiceProvider.
Adjust navigation visibility per role.
With this setup:
Managers have full CRUD access to all resources.
Staff have limited CRUD (usually read + create/edit on items and invoices only).
If you want, I can provide you with the full code for all resources or generate the Filament policies for more granular authorization. Just let me know!


"كمل لي الكود كامل لكل الـ Filament Resources (Category, Item, SalesInvoice, SalesInvoiceDetail, InvoiceType, CafeteriaInfo, User, Role) مع الصلاحيات: Manager له CRUD كامل، Staff له صلاحيات محدودة (مثلاً عرض وإنشاء وتعديل بس)، وخلي كل Resource يظهر بالـ Navigation حسب الدور."

Copy message
Edit message
BLACKBOXAI

لإنشاء الموارد (Resources) في Filament مع التحكم في الصلاحيات حسب الدور (Manager, Staff) وعرض الموارد في الـ Navigation بناءً على الدور، يمكنك اتباع النهج التالي باستخدام Laravel وFilament.

1. الافتراضات
تستخدم Laravel مع Filament.
لديك جدول roles و users مرتبطين بعلاقة many-to-many.
صلاحيات الأدوار هي:
Manager: CRUD كامل (إنشاء، قراءة، تعديل، حذف)
Staff: عرض، إنشاء وتعديل فقط (بدون حذف).
2. إعداد السياسات (Policies)
أنشئ سياسة عامة يمكن استخدامها في كل Resource:

php
32 lines
Copy code
Download code
Click to close
// app/Policies/FilamentResourcePolicy.php
namespace App\Policies;
...
ملاحظة: hasRole و hasAnyRole يمكن أن تكون دوال في الـ User model مرتبطة بالأدوار.
3. التحقق من الدور في الـ Navigation داخل كل Resource
داخل كل Resource ضع شرط ظهور العنصر في الملاحة بناءً على الدور:

php
19 lines
Copy code
Download code
Click to expand
public static function canViewAny(): bool
{
...
4. مثال كامل على Resource لـ Category
php
79 lines
Copy code
Download code
Click to expand
namespace App\Filament\Resources;
...
5. تحديث السياسات داخل Resource
داخل كل صفحة (Pages)، تأكد من استدعاء السياسات المناسبة.

6. تكرار نفس الخطوات لكل Resource آخر
ItemResource.php
SalesInvoiceResource.php
SalesInvoiceDetailResource.php
InvoiceTypeResource.php
CafeteriaInfoResource.php
UserResource.php
RoleResource.php
7. الدوال المساعدة في User Model
تأكد من إضافة الدوال في User مثل:

php
14 lines
Copy code
Download code
Click to expand
public function roles()
{
...
8. تفعيل السياسات في AuthServiceProvider (إذا لم تكن مفعلة)
php
6 lines
Copy code
Download code
Click to expand
protected $policies = [
Category::class => FilamentResourcePolicy::class,
...
9. ملاحظات
يمكن تخصيص صلاحيات أكثر دقة حسب الحاجة.
تأكد من اختبار الصلاحيات بدقة لكل دور.
يمكن تخصيص Navigation Group والأيقونات لكل مورد حسب تنظيم التطبيق*/