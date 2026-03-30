import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/summary_model.dart';
import '../models/vendor_model.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(DashboardInitial()) {

    on<LoadDashboardData>((event, emit) async {
      emit(DashboardLoading());

      try {
        // ડેટા લોડ થતો હોય તેવો અનુભવ આપવા માટે થોડો સમય થોભો
        await Future.delayed(const Duration(seconds: 1));

        // અહીં DashboardLoaded ના બધા પેરામીટર્સ સાચા ક્રમમાં આપવા
        emit(DashboardLoaded(
          businessName: "Mangroliya Tea Shop",
          receiveAmount: "12,450",
          collectedAmount: "2,150", // આ ફિલ્ડ ઉમેરવું જરૂરી છે
          pendingCount: 28,
          vendors: [
            VendorModel(
              name: 'Shree Water Supply',
              lastTransaction: '2 days ago',      // ફિલ્ડનું નામ મોડેલ મુજબ રાખવું
              amountOwed: '240',           // સ્ટ્રિંગમાં રકમ આપવી
              logoPath: 'assets/water.png', // મોડેલ મુજબ ફિલ્ડ
              category: 'Water',
              isPaymentPending: true,
            ),
            VendorModel(
              name: 'Milky Way Dairy',
              lastTransaction: 'Yesterday',
              amountOwed: '1,850',
              logoPath: 'assets/dairy.png',
              category: 'Milk',
              isPaymentPending: true,
            ),
          ],

          summaries: [
            SummaryModel(
              title: "To Receive",
              amount: "12,450",
              subtitle: "↑ 12%",
              icon: Icons.arrow_downward,
              iconColor: Colors.green,
              bgColor: Colors.green.shade50,
            ),
            SummaryModel(
              title: "Collected",
              amount: "2,150",
              subtitle: "✓ Today",
              icon: Icons.account_balance_wallet,
              iconColor: Colors.blue,
              bgColor: Colors.blue.shade50,
            ),
          ],


        ));
      } catch (e) {
        emit(DashboardError("ડેટા લોડ કરવામાં સમસ્યા આવી છે: ${e.toString()}"));
      }
    });
  }
}