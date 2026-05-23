import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../auth/providers/auth_provider.dart';

/// القائمة الجانبية للوحة التحكم
final class Sidebar extends ConsumerWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authNotifier = ref.read(authProvider.notifier);

    // عناصر القائمة
    const items = [
      (Icons.dashboard_outlined, 'نظرة عامة', true),
      (Icons.shopping_bag_outlined, 'الطلبات', false),
      (Icons.inventory_2_outlined, 'المنتجات', false),
      (Icons.settings_outlined, 'الإعدادات', false),
    ];

    return Container(
      width: 260,
      decoration: const BoxDecoration(
        color: AppColors.card,
        border: Border(left: BorderSide(color: AppColors.border)),
      ),
      child: Column(
        children: [
          // الشعار
          const Padding(
            padding: EdgeInsets.all(24),
            child: Row(
              children: [
                Icon(Icons.circle, color: AppColors.accent, size: 10),
                SizedBox(width: 8),
                Text(
                  'SellerFlow',
                  style: TextStyle(
                    fontFamily: 'Syne',
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // عناصر القائمة
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: items.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: ListTile(
                    leading: Icon(item.$1, size: 22),
                    title: Text(
                      item.$2,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    selected: item.$3,
                    selectedTileColor: AppColors.accent,
                    selectedColor: Colors.white,
                    onTap: () {},
                  ),
                );
              }).toList(),
            ),
          ),

          const Divider(height: 1),

          // زر تسجيل الخروج
          Padding(
            padding: const EdgeInsets.all(16),
            child: ListTile(
              leading: const Icon(
                Icons.logout,
                size: 22,
                color: AppColors.mid,
              ),
              title: const Text(
                'تسجيل الخروج',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColors.mid,
                  fontSize: 14,
                ),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              onTap: () {
                authNotifier.logout();
                context.goNamed('landing');
              },
            ),
          ),
        ],
      ),
    );
  }
}
