import 'package:flutter/material.dart';
import '../../../Core/Colors/app_colors.dart';
import '../../../Core/Radius/AppRadius.dart';
import '../../../Data/ProfileItem.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ProfileItem> items = [
      ProfileItem(title: "بيانات المتجر", subtitle: "متجر الأمل", icon: Icons.storefront_outlined),
      ProfileItem(title: "المنطقة", subtitle: "الكرادة", icon: Icons.location_on_outlined),
      ProfileItem(title: "رقم الهاتف", subtitle: "0771-234-5678", icon: Icons.phone_outlined),
      ProfileItem(title: "الإشعارات", subtitle: "مفعلة", icon: Icons.notifications_none_outlined),
      ProfileItem(title: "اللغة", subtitle: "العربية", icon: Icons.language),
      ProfileItem(title: "شروط الاستخدام", icon: Icons.description_outlined),
      ProfileItem(title: "تغير كلمة المرور", icon: Icons.lock_outline_rounded),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSizes.paddingMd),
          children: [
            // 1. الجزء العلوي (الاسم والتقييم)
            _buildHeader(),
            const SizedBox(height: 20),
            _buildStatsRow(),
            const SizedBox(height: 24),

            // 2. قائمة الإعدادات
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppSizes.radiusLg),
              ),
              child: Column(
                children: items.map((item) => _buildProfileTile(item)).toList(),
              ),
            ),

            const SizedBox(height: 24),

            // 3. زر تسجيل الخروج
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Color(0xFFFFE5E5)),
                backgroundColor: const Color(0xFFFFF5F5),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text("تسجيل الخروج", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          height: 60, width: 60,
          decoration: BoxDecoration(color: AppColors.primaryBlue, borderRadius: BorderRadius.circular(16)),
          child: const Center(child: Text("م", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold))),
        ),
        const SizedBox(width: 16),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text("متجر الأمل", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const Text("أبو أحمد • الكرادة", style: TextStyle(color: Colors.grey)),
          Row(children: const [
            Icon(Icons.circle, size: 10, color: Colors.green),
            SizedBox(width: 4),
            Text("حساب نشط ومفعل", style: TextStyle(color: Colors.green, fontSize: 12)),
          ]),
        ]),
      ],
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        _statCard("تقييم المتجر", "4.8", Icons.star, Colors.amber),
        const SizedBox(width: 10),
        _statCard("إجمالي الطلبات", "231", Icons.shopping_bag, Colors.green),
        const SizedBox(width: 10),
        _statCard("إجمالي الطلبات", "247", Icons.inventory, Colors.blue),
      ],
    );
  }

  Widget _statCard(String title, String val, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
        child: Column(children: [
          Text(val, style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 16)),
          Text(title, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        ]),
      ),
    );
  }

  Widget _buildProfileTile(ProfileItem item) {
    return ListTile(
      leading: Icon(item.icon, color: AppColors().titleText),
      title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (item.subtitle != null) Text(item.subtitle!, style: const TextStyle(color: Colors.grey)),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}