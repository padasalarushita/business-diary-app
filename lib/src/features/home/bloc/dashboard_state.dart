import '../models/summary_model.dart';
import '../models/vendor_model.dart';

abstract class DashboardState {}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final String businessName;
  final String receiveAmount;
  final String collectedAmount;
  final int pendingCount;

  final List<VendorModel> vendors;
  final List<SummaryModel> summaries;



  DashboardLoaded({
    required this.businessName,
    required this.receiveAmount,
    required this.collectedAmount,
    required this.pendingCount,
    required this.vendors,
    required this.summaries,

  });
}

class DashboardError extends DashboardState {
  final String message;
  DashboardError(this.message);
}