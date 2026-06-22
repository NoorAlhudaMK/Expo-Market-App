// --- events/reports_event.dart ---
abstract class ReportsEvent {}

// حدث لجلب بيانات التقارير (عند فتح الصفحة أو عند الضغط على زر تحديث)
class FetchReports extends ReportsEvent {
  final String period; // مثل: "هذا الأسبوع", "هذا الشهر"
  FetchReports({this.period = "this_week"});
}