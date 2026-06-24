import 'package:flutter/material.dart';

class SellerDashboardScreen extends StatelessWidget {
  const SellerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: _buildAppBar(),
      drawer: _buildDrawer(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _buildWelcome(),
            const SizedBox(height: 20),
            _buildStatsGrid(),
            const SizedBox(height: 20),
            _buildRecentOrders(),
            const SizedBox(height: 20),
            _buildRatingSection(),
            const SizedBox(height: 20),
            _buildMessagesSection(),
            const SizedBox(height: 20),
            _buildActionButtons(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      centerTitle: false,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const Text(
            'GAZA GATE',
            style: TextStyle(
              color: Color(0xFF1A1A2E),
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFE07B39),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.storefront, color: Colors.white, size: 20),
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
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: const Text(
                  '+9',
                  style: TextStyle(color: Colors.white, fontSize: 9),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 8),
      ],
      leading: Builder(
        builder: (context) => IconButton(
          icon: const Icon(Icons.menu, color: Color(0xFF1A1A2E)),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
    );
  }

  // عدّل _buildDrawer يستقبل context
Widget _buildDrawer(BuildContext context) {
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
                child: Icon(Icons.person, color: Color(0xFFE07B39), size: 32),
              ),
              SizedBox(height: 8),
              Text('اسم البائع',
                  style: TextStyle(color: Colors.white, fontSize: 16)),
            ],
          ),
        ),
        _drawerItem(context, Icons.dashboard_outlined, 'لوحة التحكم', '/seller_dashboard'),
        _drawerItem(context, Icons.inventory_2_outlined, 'المنتجات', '/products'),
        _drawerItem(context, Icons.store_outlined, 'ملف المتجر', '/'),
        _drawerItem(context, Icons.star_outline, 'المزيد', '/'),
        _drawerItem(context, Icons.logout, 'تسجيل الخروج', '/'),
      ],
    ),
  );
}

  Widget _drawerItem(BuildContext context ,IconData icon, String title , String route) {
    return ListTile(
      trailing: Icon(icon, color: const Color(0xFFE07B39)),
      title: Text(title,
          textAlign: TextAlign.right,
          style: const TextStyle(fontWeight: FontWeight.w500)),
      onTap: () {
        Navigator.pop(context);
        if(route.isNotEmpty){
          Navigator.pushNamed(context, route);
        }
      },
    );
  }

  Widget _buildWelcome() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            'مرحباً بك في Gaza-Gate',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A2E),
            ),
          ),
          SizedBox(height: 4),
          Text(
            'إليك نظرة عامة على متجرك ونشاطاته',
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    final stats = [
      {'label': 'طلبات قيد الانتظار', 'value': '7', 'sub': 'بحاجة لاتخاذ إجراء', 'icon': Icons.hourglass_empty},
      {'label': 'طلبات قيد التنفيذ', 'value': '12', 'sub': 'قيد المعالجة الآن', 'icon': Icons.autorenew},
      {'label': 'المنتجات النشطة', 'value': '24', 'sub': 'معروضة للجمهور', 'icon': Icons.inventory_2_outlined},
      {'label': 'الطلبات المكتملة', 'value': '58', 'sub': 'منجزات هذا الشهر', 'icon': Icons.check_circle_outline},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.4,
      ),
      itemCount: stats.length,
      itemBuilder: (_, i) => _buildStatCard(
        label: stats[i]['label'] as String,
        value: stats[i]['value'] as String,
        sub: stats[i]['sub'] as String,
        icon: stats[i]['icon'] as IconData,
      ),
    );
  }

  Widget _buildStatCard({
    required String label,
    required String value,
    required String sub,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: const Color(0xFFE07B39), size: 22),
          Text(
            value,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A2E),
            ),
          ),
          Text(label,
              textAlign: TextAlign.right,
              style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1A2E))),
          Text(sub,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildRecentOrders() {
    final orders = [
      {'id': 'ORD-001', 'name': 'أحمد محمد', 'price': '150₪', 'status': 'قيد التنفيذ', 'color': 0xFFFF9800},
      {'id': 'ORD-002', 'name': 'فاطمة علي', 'price': '280₪', 'status': 'موضوع جديد', 'color': 0xFF2196F3},
      {'id': 'ORD-003', 'name': 'محمود حسن', 'price': '95₪', 'status': 'مكتمل', 'color': 0xFF4CAF50},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {},
                child: const Text('عرض الكل ←',
                    style: TextStyle(
                        color: Color(0xFFE07B39), fontSize: 12)),
              ),
              const Text(
                'الطلبات الأخيرة',
                style: TextStyle(
                    fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...orders.map((o) => _buildOrderItem(
                id: o['id'] as String,
                name: o['name'] as String,
                price: o['price'] as String,
                status: o['status'] as String,
                statusColor: Color(o['color'] as int),
              )),
        ],
      ),
    );
  }

  Widget _buildOrderItem({
    required String id,
    required String name,
    required String price,
    required String status,
    required Color statusColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(status,
                style: TextStyle(
                    color: statusColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w600)),
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(id,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 13)),
              Text(name,
                  style:
                      const TextStyle(color: Colors.grey, fontSize: 11)),
            ],
          ),
          const SizedBox(width: 10),
          CircleAvatar(
            radius: 18,
            backgroundColor: const Color(0xFFF2EBE3),
            child: Text(
              name[0],
              style: const TextStyle(
                  color: Color(0xFFE07B39), fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Text('تقييم المتجر ⭐',
              style:
                  TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('4.7',
                      style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1A2E))),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 18),
                      Icon(Icons.star, color: Colors.amber, size: 18),
                      Icon(Icons.star, color: Colors.amber, size: 18),
                      Icon(Icons.star, color: Colors.amber, size: 18),
                      Icon(Icons.star_half, color: Colors.amber, size: 18),
                    ],
                  ),
                  Text('3 تقييمات حديثة',
                      style: TextStyle(color: Colors.grey, fontSize: 11)),
                ],
              ),
              const SizedBox(width: 20),
              Expanded(child: _buildRatingBars()),
            ],
          ),
          const Divider(height: 24),
          ...[
            ('أحمد محمد', 5, 'جيد المنتج مميز'),
            ('فاطمة علي', 4, 'جودة عالية، التوصيل كان ممتاز'),
            ('محمود حسن', 5, 'شكراً جزيلاً'),
          ].map((r) => _buildReviewItem(r.$1, r.$2, r.$3)),
        ],
      ),
    );
  }

  Widget _buildRatingBars() {
    final bars = [
      {'stars': 5, 'value': 0.8},
      {'stars': 4, 'value': 0.6},
      {'stars': 3, 'value': 0.2},
      {'stars': 2, 'value': 0.1},
      {'stars': 1, 'value': 0.05},
    ];
    return Column(
      children: bars.map((b) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: b['value'] as double,
                    backgroundColor: Colors.grey.shade200,
                    color: const Color(0xFFE07B39),
                    minHeight: 6,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Text('${b['stars']}',
                  style: const TextStyle(fontSize: 11, color: Colors.grey)),
              const Icon(Icons.star, size: 11, color: Colors.amber),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildReviewItem(String name, int stars, String comment) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 13)),
                  Row(
                    children: List.generate(
                        stars,
                        (_) => const Icon(Icons.star,
                            color: Colors.amber, size: 14)),
                  ),
                ],
              ),
              const SizedBox(width: 10),
              CircleAvatar(
                radius: 18,
                backgroundColor: const Color(0xFFF2EBE3),
                child: Text(name[0],
                    style: const TextStyle(
                        color: Color(0xFFE07B39),
                        fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(comment,
              textAlign: TextAlign.right,
              style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildMessagesSection() {
    final messages = [
      ('أحمد محمد', 'هل المنتج متوفر؟'),
      ('فاطمة علي', 'شكراً جزيلاً'),
      ('محمود حسن', 'هل يوجد حسم لكميات الكبيرة؟'),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {},
                child: const Text('فتح المحادثات',
                    style: TextStyle(
                        color: Color(0xFFE07B39), fontSize: 12)),
              ),
              const Row(
                children: [
                  Text('الرسائل',
                      style: TextStyle(
                          fontSize: 15, fontWeight: FontWeight.bold)),
                  SizedBox(width: 6),
                  Icon(Icons.chat_bubble_outline,
                      color: Color(0xFFE07B39), size: 18),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...messages.map((m) => _buildMessageItem(m.$1, m.$2)),
        ],
      ),
    );
  }

  Widget _buildMessageItem(String name, String message) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          const Icon(Icons.arrow_back_ios,
              size: 12, color: Colors.grey),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(name,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 13)),
              Text(message,
                  style: const TextStyle(
                      color: Colors.grey, fontSize: 11)),
            ],
          ),
          const SizedBox(width: 10),
          CircleAvatar(
            radius: 18,
            backgroundColor: const Color(0xFFF2EBE3),
            child: Text(name[0],
                style: const TextStyle(
                    color: Color(0xFFE07B39),
                    fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE07B39),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
              elevation: 0,
            ),
            icon: const Icon(Icons.inventory_2_outlined,
                color: Colors.white, size: 20),
            label: const Column(
              children: [
                Text('إدارة المنتجات',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14)),
                Text('أضف وعدّل منتجاتك بسهولة',
                    style:
                        TextStyle(color: Colors.white70, fontSize: 10)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1A1A2E),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
              elevation: 0,
            ),
            icon: const Icon(Icons.shopping_cart_outlined,
                color: Colors.white, size: 20),
            label: const Column(
              children: [
                Text('متابعة الطلبات',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14)),
                Text('تتبع وإدارة الطلبات',
                    style:
                        TextStyle(color: Colors.white70, fontSize: 10)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}