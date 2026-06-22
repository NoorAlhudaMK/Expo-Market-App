import 'package:flutter/material.dart';

class AppColors {
  // تم تحديث الألوان لتناسب الواجهة الفاتحة الظاهرة في الصور

  static const Color primaryBlue = Color(0xFF2563EB);    // اللون الأزرق الأساسي للأزرار والشعارات
  static const Color scaffoldBackground = Color(0xFFF3F4F6); // لون خلفية الشاشة (رمادي فاتح جداً)
  static const Color cardBackground = Colors.white;      // لون خلفية البطاقات والحاويات
  static const Color textMain = Color(0xFF1F2937);       // لون النصوص الرئيسية (رمادي داكن جداً)
  static const Color textSecondary = Color(0xFF6B7280);  // لون النصوص الفرعية والأيقونات
  static const Color inputFill = Colors.white;           // خلفية حقول الإدخال
  static const Color inputBorder = Color(0xFFE5E7EB);    // لون حدود الحقول

  // ألوان الحالة (حسب الصور)
  static const Color successGreen = Color(0xFF059669);   // الأخضر للحالات المكتملة
  static const Color warningOrange = Color(0xFFD97706);  // البرتقالي للحالات قيد التجهيز
  static const Color infoBlue = Color(0xFF3B82F6);       // الأزرق للحالات في الطريق
  static const Color dangerRed = Color(0xFFDC2626);      // الأحمر للحالات الملغية

  // شريط التنقل السفلي
  static const Color bottomBarBackground = Colors.white;
  static const Color bottomBarActive = Color(0xFF2563EB);
  static const Color bottomBarInactive = Color(0xFF9CA3AF);

  // Getters للوصول السهل
  Color get primary => primaryBlue;
  Color get background => scaffoldBackground;
  Color get cardBg => cardBackground;
  Color get titleText => textMain;
  Color get subtitleText => textSecondary;
}