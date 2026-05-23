import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// موفر خدمة التخزين - يتم تجاوزه في main.dart
final storageServiceProvider = Provider<StorageService>((ref) {
  throw UnimplementedError('يجب تجاوزه في main.dart');
});

/// خدمة تخزين محلي بسيطة
final class StorageService {
  final SharedPreferences _prefs;

  StorageService(this._prefs);

  // مفتاح الجلسة
  static const _sessionKey = 'user_session';

  // ========================
  // دوال عامة
  // ========================

  Future<bool> _remove(String key) => _prefs.remove(key);

  Future<bool> _setJson(String key, dynamic value) =>
      _prefs.setString(key, jsonEncode(value));

  T? _getJson<T>(String key, T Function(Map<String, dynamic>) fromJson) {
    final data = _prefs.getString(key);
    if (data == null) return null;
    try {
      return fromJson(jsonDecode(data) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  // ========================
  // إدارة الجلسة
  // ========================

  /// حفظ جلسة المستخدم بعد التسجيل
  Future<void> saveSession({
    required String name,
    required String email,
    required String plan,
  }) async {
    final data = {
      'name': name,
      'email': email,
      'plan': plan,
      'trialEnds': DateTime.now().add(const Duration(days: 14)).toIso8601String(),
      'createdAt': DateTime.now().toIso8601String(),
    };
    await _setJson(_sessionKey, data);
  }

  /// استرجاع الجلسة الحالية
  Map<String, dynamic>? getSession() =>
      _getJson(_sessionKey, (json) => json);

  /// حذف الجلسة (تسجيل الخروج)
  Future<void> clearSession() => _remove(_sessionKey);

  /// هل المستخدم مسجل دخوله؟
  bool get isLoggedIn => _prefs.containsKey(_sessionKey);

  /// الأيام المتبقية في التجربة
  int get daysLeft {
    final session = getSession();
    if (session == null) return 0;

    final trialEndsStr = session['trialEnds'] as String?;
    if (trialEndsStr == null) return 0;

    final trialEnds = DateTime.tryParse(trialEndsStr);
    if (trialEnds == null) return 0;

    return trialEnds.difference(DateTime.now()).inDays.clamp(0, 14);
  }
}
