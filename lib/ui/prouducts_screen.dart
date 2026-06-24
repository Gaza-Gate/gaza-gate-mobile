import 'package:flutter/material.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // بيانات تجريبية - ستأتي من API لاحقاً
  final List<Map<String, dynamic>> _products = [
    {
      'id': '1',
      'name': 'زيت زيتون فلسطيني',
      'category': 'الأطعمة',
      'price': '45₪',
      'quantity': 20,
      'status': 'نشط',
      'image': null,
    },
    {
      'id': '2',
      'name': 'بلوزة صيفي',
      'category': 'ملابس',
      'price': '65₪',
      'quantity': 15,
      'status': 'نشط',
      'image': null,
    },
  ];

  List<Map<String, dynamic>> get _filteredProducts {
    if (_searchQuery.isEmpty) return _products;
    return _products
        .where((p) =>
            p['name'].toString().contains(_searchQuery) ||
            p['category'].toString().contains(_searchQuery))
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _deleteProduct(String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('حذف المنتج', textAlign: TextAlign.right),
        content: const Text('هل أنت متأكد من حذف هذا المنتج؟',
            textAlign: TextAlign.right),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              setState(() => _products.removeWhere((p) => p['id'] == id));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم حذف المنتج ✅'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text('حذف', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _toggleVisibility(String id) {
    setState(() {
      final product = _products.firstWhere((p) => p['id'] == id);
      product['status'] = product['status'] == 'نشط' ? 'مخفي' : 'نشط';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: _buildAppBar(),
      drawer: _buildDrawer(),
      body: Column(
        children: [
          // الهيدر
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text(
                  'ادارة المنتجات',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                const Text(
                  'اضافة وتعديل وحذف منتجاتك',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const SizedBox(height: 16),
                // شريط البحث
                TextField(
                  controller: _searchController,
                  textAlign: TextAlign.right,
                  onChanged: (v) => setState(() => _searchQuery = v),
                  decoration: InputDecoration(
                    hintText: 'البحث عن المنتج',
                    hintStyle: const TextStyle(color: Colors.grey),
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    filled: true,
                    fillColor: const Color(0xFFF5F5F5),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 16),
                  ),
                ),
              ],
            ),
          ),
          // المنتجات
          Expanded(
            child: _filteredProducts.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inventory_2_outlined,
                            size: 64, color: Colors.grey),
                        SizedBox(height: 12),
                        Text('لا توجد منتجات',
                            style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.62,
                    ),
                    itemCount: _filteredProducts.length,
                    itemBuilder: (_, i) =>
                        _buildProductCard(_filteredProducts[i]),
                  ),
          ),
        ],
      ),
      // زر إضافة منتج
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddProductSheet(),
        backgroundColor: const Color(0xFFE07B39),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'إضافة منتج جديد',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    final bool isActive = product['status'] == 'نشط';

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // صورة المنتج
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(16)),
            child: Container(
              height: 130,
              width: double.infinity,
              color: const Color(0xFFF2EBE3),
              child: product['image'] != null
                  ? Image.network(product['image'], fit: BoxFit.cover)
                  : const Center(
                      child: Icon(Icons.image_outlined,
                          size: 48, color: Color(0xFFE07B39)),
                    ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // الاسم والحالة
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: isActive
                            ? Colors.green.withOpacity(0.1)
                            : Colors.grey.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        product['status'],
                        style: TextStyle(
                          color: isActive ? Colors.green : Colors.grey,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      product['name'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: Color(0xFF1A1A2E),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                // التصنيف
                Text(
                  product['category'],
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
                const SizedBox(height: 6),
                // السعر والكمية
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      product['price'],
                      style: const TextStyle(
                        color: Color(0xFFE07B39),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      'الكمية: ${product['quantity']}',
                      style:
                          const TextStyle(color: Colors.grey, fontSize: 11),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Divider(height: 1),
                const SizedBox(height: 8),
                // أزرار الإجراءات
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // حذف
                    GestureDetector(
                      onTap: () => _deleteProduct(product['id']),
                      child: const Icon(Icons.delete_outline,
                          color: Colors.red, size: 20),
                    ),
                    // إخفاء/إظهار
                    GestureDetector(
                      onTap: () => _toggleVisibility(product['id']),
                      child: Row(
                        children: [
                          Text(
                            isActive ? 'إخفاء' : 'إظهار',
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 11),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            isActive
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: Colors.grey,
                            size: 16,
                          ),
                        ],
                      ),
                    ),
                    // تعديل
                    GestureDetector(
                      onTap: () => _showEditProductSheet(product),
                      child: Row(
                        children: const [
                          Text('تعديل',
                              style: TextStyle(
                                  color: Color(0xFFE07B39), fontSize: 11)),
                          SizedBox(width: 4),
                          Icon(Icons.edit_outlined,
                              color: Color(0xFFE07B39), size: 16),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showAddProductSheet() {
    _showProductSheet(title: 'إضافة منتج جديد');
  }

  void _showEditProductSheet(Map<String, dynamic> product) {
    _showProductSheet(title: 'تعديل المنتج', product: product);
  }

  void _showProductSheet({
    required String title,
    Map<String, dynamic>? product,
  }) {
    final nameController =
        TextEditingController(text: product?['name'] ?? '');
    final priceController =
        TextEditingController(text: product?['price'] ?? '');
    final categoryController =
        TextEditingController(text: product?['category'] ?? '');
    final quantityController =
        TextEditingController(text: product?['quantity']?.toString() ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _sheetField('اسم المنتج', nameController),
            const SizedBox(height: 12),
            _sheetField('التصنيف', categoryController),
            const SizedBox(height: 12),
            _sheetField('السعر', priceController,
                type: TextInputType.number),
            const SizedBox(height: 12),
            _sheetField('الكمية', quantityController,
                type: TextInputType.number),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if (product == null) {
                    setState(() {
                      _products.add({
                        'id': DateTime.now().toString(),
                        'name': nameController.text,
                        'category': categoryController.text,
                        'price': priceController.text,
                        'quantity':
                            int.tryParse(quantityController.text) ?? 0,
                        'status': 'نشط',
                        'image': Image.asset('assets/images/container1.png'),
                      });
                    });
                  } else {
                    setState(() {
                      product['name'] = nameController.text;
                      product['category'] = categoryController.text;
                      product['price'] = priceController.text;
                      product['quantity'] =
                          int.tryParse(quantityController.text) ?? 0;
                    });
                  }
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(product == null
                          ? 'تمت إضافة المنتج ✅'
                          : 'تم تعديل المنتج ✅'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE07B39),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  product == null ? 'إضافة' : 'حفظ التعديلات',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _sheetField(String label, TextEditingController controller,
      {TextInputType type = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(label,
            style: const TextStyle(
                fontWeight: FontWeight.w500, fontSize: 13)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          textAlign: TextAlign.right,
          keyboardType: type,
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFFF5F5F5),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const Text(
            'GAZA GATE',
            style: TextStyle(
                color: Color(0xFF1A1A2E),
                fontWeight: FontWeight.bold,
                fontSize: 16),
          ),
          const SizedBox(width: 8),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFE07B39),
              borderRadius: BorderRadius.circular(8),
            ),
            child:
                const Icon(Icons.storefront, color: Colors.white, size: 20),
          ),
        ],
      ),
      actions: [
        Stack(
          children: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined,
                  color: Color(0xFF1A1A2E)),
              onPressed: () {},
            ),
            Positioned(
              right: 8,
              top: 8,
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                    color: Colors.red, shape: BoxShape.circle),
                child: const Text('+9',
                    style:
                        TextStyle(color: Colors.white, fontSize: 9)),
              ),
            ),
          ],
        ),
      ],
      leading: Builder(
        builder: (context) => IconButton(
          icon: const Icon(Icons.menu, color: Color(0xFF1A1A2E)),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFFE07B39)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.end,
              children: const [
                CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 28,
                  child: Icon(Icons.person,
                      color: Color(0xFFE07B39), size: 32),
                ),
                SizedBox(height: 8),
                Text('اسم البائع',
                    style:
                        TextStyle(color: Colors.white, fontSize: 16)),
              ],
            ),
          ),
          _drawerItem(Icons.dashboard_outlined, 'لوحة التحكم','/seller_dashboard'),
          _drawerItem(
              Icons.inventory_2_outlined, 'المنتجات', '/products'),
          _drawerItem(
              Icons.store_outlined, 'ملف المتجر', '/store-profile'),
          _drawerItem(Icons.star_outline, 'المزيد', ''),
          _drawerItem(Icons.logout, 'تسجيل الخروج', '/'),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, String route) {
    final bool isActive = route == '/products';
    return ListTile(
      tileColor: isActive
          ? const Color(0xFFE07B39).withOpacity(0.08)
          : null,
      trailing: Icon(icon,
          color: isActive
              ? const Color(0xFFE07B39)
              : Colors.grey),
      title: Text(
        title,
        textAlign: TextAlign.right,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: isActive
              ? const Color(0xFFE07B39)
              : const Color(0xFF1A1A2E),
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        if (route.isNotEmpty && route != '/products') {
          Navigator.pushNamed(context, route);
        }
      },
    );
  }
}