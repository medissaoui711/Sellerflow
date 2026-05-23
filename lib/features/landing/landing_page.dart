import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../auth/providers/auth_provider.dart';
import 'widgets/hero_section.dart';

/// الصفحة الرئيسية - حاوية فقط
final class LandingPage extends ConsumerStatefulWidget {
  const LandingPage({super.key});

  @override
  ConsumerState<LandingPage> createState() => _LandingPageState();
}

final class _LandingPageState extends ConsumerState<LandingPage> {
  final _scrollController = ScrollController();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  bool _isScrolled = false;
  // ignore: unused_field
  bool _isSubmitting = false;


  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final scrolled = _scrollController.offset > 40;
      if (_isScrolled != scrolled) setState(() => _isScrolled = scrolled);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  /// تمرير إلى موضع معين
  void _scrollTo(double offset) {
    _scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  /// بدء التجربة المجانية
  // ignore: unused_element
  Future<void> _startTrial(String plan) async {
    setState(() => _isSubmitting = true);

    final error = await ref.read(authProvider.notifier).signup(
      name: _nameController.text,
      email: _emailController.text,
      plan: plan,
    );

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error), backgroundColor: AppColors.red),
      );
      return;
    }

    // التوجيه إلى لوحة التحكم
    if (!mounted) return;
    context.goNamed('dashboard');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // المحتوى الرئيسي
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                HeroSection(onStartTrial: () => _scrollTo(2800)),
                // سيتم إضافة باقي الأقسام لاحقاً
                Container(height: 500, color: AppColors.paper),
              ],
            ),
          ),

          // شريط التنقل الثابت
          Positioned(
            top: 0, left: 0, right: 0,
            child: _NavBar(
              isScrolled: _isScrolled,
              onScrollTo: _scrollTo,
            ),
          ),
        ],
      ),
    );
  }
}

/// شريط التنقل
final class _NavBar extends StatelessWidget {
  final bool isScrolled;
  final void Function(double) onScrollTo;

  const _NavBar({required this.isScrolled, required this.onScrollTo});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
      decoration: BoxDecoration(
        color: AppColors.paper.withValues(alpha: isScrolled ? 0.96 : 0.88),
        border: Border(
          bottom: BorderSide(
            color: isScrolled ? AppColors.border : Colors.transparent,
          ),
        ),
        boxShadow: isScrolled
            ? [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10)]
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // الشعار
          GestureDetector(
            onTap: () => onScrollTo(0),
            child: const Row(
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

          // روابط التنقل
          Row(
            children: [
              _NavLink('المزايا', () => onScrollTo(700)),
              const SizedBox(width: 28),
              _NavLink('الأسعار', () => onScrollTo(1400)),
              const SizedBox(width: 28),
              FilledButton(
                onPressed: () => onScrollTo(2800),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.ink,
                  foregroundColor: AppColors.paper,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
                child: const Text('ابدأ مجاناً', style: TextStyle(fontSize: 13)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// رابط في شريط التنقل
final class _NavLink extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const _NavLink(this.text, this.onTap);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.mid,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
