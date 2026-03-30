import '../models/summary_model.dart';
import '../models/vendor_model.dart';

abstract class DashboardState {}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

// આ સૌથી બેસ્ટ રીત છે: એક જ Loaded સ્ટેટમાં બધો ડેટા
class DashboardLoaded extends DashboardState {
  // બિઝનેસ સમરીનો ડેટા
  final String businessName;
  final String receiveAmount;
  final String collectedAmount; // ઉમેરેલું
  final int pendingCount;

  // વેન્ડર્સનો ડેટા (તમારા VendorModel નો લિસ્ટ)
  final List<VendorModel> vendors;
  final List<SummaryModel> summaries;


  // એક્ટિવિટી ટાઈમલાઈન (જો ભવિષ્યમાં ઉમેરવું હોય)
  // final List<ActivityModel> activities;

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