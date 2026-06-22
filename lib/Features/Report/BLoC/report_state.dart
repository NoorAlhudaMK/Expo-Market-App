
import '../../../Data/ReportModel.dart';

abstract class ReportsState {}

class ReportsLoading extends ReportsState {}

class ReportsLoaded extends ReportsState {
  final ReportData reportData;
  ReportsLoaded(this.reportData);
}

class ReportsError extends ReportsState {
  final String message;
  ReportsError(this.message);
}