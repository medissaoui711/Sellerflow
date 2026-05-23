import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/services/storage_service.dart';

/// حالة المصادقة
final class AuthState {
  final bool isLoading;
  final String? name;
  final String? email;
  final String? plan;
  final int daysLeft;
  final String? error;

  const AuthState({
    this.isLoading = false,
    this.name,
    this.email,
    this.plan,
    this.daysLeft = 0,
    this.error,
  });

  AuthState copyWith({
    bool? isLoading,
    String? name,
    String? email,
    String? plan,
    int? daysLeft,
    String? error,
    bool clearError = false,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      name: name ?? this.name,
      email: email ?? this.email,
      plan: plan ?? this.plan,
      daysLeft: daysLeft ?? this.daysLeft,
      error: clearError ? null : error ?? this.error,
    );
  }

  /// هل المستخدم مسجل دخوله؟
  bool get isAuthenticated => name != null && email != null;
}

/// منطق المصادقة
final class AuthNotifier extends StateNotifier<AuthState> {
  final StorageService _storage;

  AuthNotifier(this._storage) : super(const AuthState()) {
    _loadSession(); // تحميل الجلسة السابقة إن وجدت
  }

  /// تحميل الجلسة من التخزين المحلي
  void _loadSession() {
    final session = _storage.getSession();
    if (session != null) {
      state = AuthState(
        name: session['name'] as String?,
        email: session['email'] as String?,
        plan: session['plan'] as String?,
        daysLeft: _storage.daysLeft,
      );
    }
  }

  /// تسجيل مستخدم جديد بتجربة مجانية
  /// ترجع null في حالة النجاح، أو رسالة خطأ
  Future<String?> signup({
    required String name,
    required String email,
    required String plan,
  }) async {
    // تحقق بسيط
    if (name.trim().isEmpty) return 'الاسم مطلوب';
    if (email.trim().isEmpty) return 'البريد الإلكتروني مطلوب';
    if (!email.contains('@')) return 'البريد الإلكتروني غير صالح';

    state = state.copyWith(isLoading: true, clearError: true);

    try {
      // محاكاة تأخير الشبكة
      await Future.delayed(const Duration(milliseconds: 800));

      // حفظ الجلسة
      await _storage.saveSession(
        name: name.trim(),
        email: email.trim(),
        plan: plan,
      );

      // تحديث الحالة
      state = AuthState(
        name: name.trim(),
        email: email.trim(),
        plan: plan,
        daysLeft: 14,
      );

      return null; // نجاح
    } catch (e) {
      state = state.copyWith(error: 'حدث خطأ في التسجيل. حاول مرة أخرى.');
      return 'حدث خطأ في التسجيل';
    }
  }

  /// تسجيل الخروج
  Future<void> logout() async {
    await _storage.clearSession();
    state = const AuthState();
  }

  /// مسح الخطأ
  void clearError() => state = state.copyWith(clearError: true);
}

/// موفر المصادقة
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final storage = ref.watch(storageServiceProvider);
  return AuthNotifier(storage);
});

/// موفرات مساعدة
final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).isAuthenticated;
});

final currentUserNameProvider = Provider<String?>((ref) {
  return ref.watch(authProvider).name;
});
