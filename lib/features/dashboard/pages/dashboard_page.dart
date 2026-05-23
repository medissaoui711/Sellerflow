import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../auth/providers/auth_provider.dart';
import '../widgets/sidebar.dart';
import '../widgets/stats_card.dart';

/// لوحة التحكم - MVP بسيط
final class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    // إذا لم يكن مسجل الدخول، ارجع للصفحة الرئيسية
    if (!authState.isAuthenticated) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.goNamed('landing');
      });
      return const SizedBox.shrink();
    }

    return Scaffold(
      body: Row(
        children: [
          // القائمة الجانبية
          const Sidebar(),

          // المحتوى الرئيسي
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // الشريط العلوي
                  _TopBar(authState: authState),
                  const SizedBox(height: 32),

                  // بطاقات الإحصائيات
                  const _StatsGrid(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// الشريط العلوي
final class _TopBar extends StatelessWidget {
  final AuthState authState;

  const _TopBar({required this.authState});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'نظرة عامة',
              style: TextStyle(
                fontFamily: 'Syne',
                fontSize: 28,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'مرحباً، ${authState.name ?? 'التاجر'} 👋',
              style: const TextStyle(
                color: AppColors.mid,
                fontSize: 15,
              ),
            ),
          ],
        ),
        const Spacer(),
        // شارة الأيام المتبقية
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: authState.daysLeft <= 3
                ? AppColors.redLight
                : AppColors.greenLight,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            authState.daysLeft <= 0
                ? 'انتهت التجربة'
                : '${authState.daysLeft} يوم متبقية',
            style: TextStyle(
              color: authState.daysLeft <= 3
                  ? AppColors.red
                  : AppColors.green,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

/// شبكة الإحصائيات
final class _StatsGrid extends StatelessWidget {
  const _StatsGrid();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: StatsCard(
            label: 'مبيعات اليوم',
            value: '14,280 ر.س',
            change: '+12.5%',
            icon: Icons.trending_up,
            color: AppColors.green,
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: StatsCard(
            label: 'طلبات نشطة',
            value: '48 طلب',
            change: '+8.2%',
            icon: Icons.shopping_bag,
            color: AppColors.blue,
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: StatsCard(
            label: 'متوسط الطلب',
            value: '297 ر.س',
            change: '-3.1%',
            icon: Icons.analytics,
            color: AppColors.orange,
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: StatsCard(
            label: 'صحة المخزون',
            value: '92%',
            change: '⚠️ 4 منخفضة',
            icon: Icons.inventory,
            color: AppColors.red,
          ),
        ),
      ],
    );
  }
}
