import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_theme.dart';

/// قسم البطل - أول ما يراه الزائر
final class HeroSection extends StatelessWidget {
  final VoidCallback onStartTrial;

  const HeroSection({super.key, required this.onStartTrial});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(40, 140, 40, 80),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [AppColors.paper, Color(0xFFF8F5ED)],
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // النص
          Expanded(
            child: _buildTextContent(),
          ).animate().fadeIn(delay: 200.ms).slideX(begin: -30, end: 0),

          const SizedBox(width: 60),

          // لوحة التحكم المصغرة
          Expanded(
            child: _MiniDashboard(),
          ).animate().fadeIn(delay: 500.ms).slideX(begin: 30, end: 0),
        ],
      ),
    );
  }

  Widget _buildTextContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // شارة التجربة المجانية
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: AppColors.greenLight,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.green.withValues(alpha: 0.15)),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.circle, color: AppColors.green, size: 6),
              SizedBox(width: 8),
              Text(
                'متاح الآن — تجربة مجانية 14 يوم',
                style: TextStyle(
                  color: AppColors.green,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 32),

        // العنوان الرئيسي
        RichText(
          text: const TextSpan(
            style: TextStyle(
              fontFamily: 'Syne',
              fontSize: 60,
              fontWeight: FontWeight.w800,
              height: 1.1,
              color: AppColors.ink,
            ),
            children: [
              TextSpan(text: 'تجارتك تحت\n'),
              TextSpan(
                text: 'سيطرتك ',
                style: TextStyle(color: AppColors.accent),
              ),
              TextSpan(text: 'الكاملة'),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // الوصف
        const Text(
          'لوحة تحليلات بسيطة للتجار: المبيعات، الطلبات، المخزون — بدون تعقيد.',
          style: TextStyle(
            fontSize: 17,
            color: AppColors.mid,
            height: 1.6,
          ),
        ),

        const SizedBox(height: 40),

        // أزرار الدعوة للإجراء
        Row(
          children: [
            FilledButton(
              onPressed: onStartTrial,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 18,
                ),
              ),
              child: const Text(
                'ابدأ التجربة المجانية →',
                style: TextStyle(fontSize: 15),
              ),
            ),
            const SizedBox(width: 16),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 18,
                ),
              ),
              child: const Text(
                'استعرض المزايا',
                style: TextStyle(fontSize: 15),
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        // ملاحظة
        const Text(
          '✓ لا بطاقة ائتمانية  ·  ✓ إعداد في 5 دقائق',
          style: TextStyle(fontSize: 12, color: AppColors.mid),
        ),
      ],
    );
  }
}

/// لوحة تحكم مصغرة للعرض
final class _MiniDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // شريط العنوان
          Container(
            padding: const EdgeInsets.all(14),
            color: AppColors.ink,
            child: const Row(
              children: [
                _Dot(color: AppColors.red),
                _Dot(color: AppColors.orange),
                _Dot(color: AppColors.green),
                SizedBox(width: 10),
                Text(
                  'SellerFlow',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontFamily: 'Syne',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // المحتوى
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // الإحصائيات
                const Row(
                  children: [
                    _Stat(label: 'مبيعات اليوم', value: '14,280', change: '+12%'),
                    SizedBox(width: 8),
                    _Stat(label: 'طلبات نشطة', value: '48', change: '3 متأخرة'),
                    SizedBox(width: 8),
                    _Stat(label: 'المخزون', value: '92%', change: '⚠️ 2'),
                  ],
                ),
                const SizedBox(height: 12),

                // الرسم البياني
                Container(
                  height: 60,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.paper,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [35, 45, 55, 42, 68, 75, 90]
                        .map((h) => _Bar(
                              height: h * 0.6,
                              opacity: [35, 45, 55, 42, 68, 75, 90]
                                      .indexOf(h) >=
                                  4
                                  ? ([35, 45, 55, 42, 68, 75, 90].indexOf(h) == 6
                                      ? 1.0
                                      : 0.6)
                                  : 0.15,
                            ))
                        .toList(),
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

final class _Dot extends StatelessWidget {
  final Color color;
  const _Dot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      margin: const EdgeInsets.only(right: 6),
      decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
    );
  }
}

final class _Stat extends StatelessWidget {
  final String label;
  final String value;
  final String change;

  const _Stat({
    required this.label,
    required this.value,
    required this.change,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.paper,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 9,
                color: AppColors.mid,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(
                fontFamily: 'Syne',
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              change,
              style: const TextStyle(
                fontSize: 9,
                color: AppColors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final class _Bar extends StatelessWidget {
  final double height;
  final double opacity;

  const _Bar({required this.height, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3),
        height: height,
        decoration: BoxDecoration(
          color: AppColors.accent.withValues(alpha: opacity),
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(4),
          ),
        ),
      ),
    );
  }
}
