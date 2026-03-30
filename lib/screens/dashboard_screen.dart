  import 'package:business_diary/models/vendor_model.dart';
  import 'package:business_diary/widgets/vendor_list_item.dart';
  import 'package:flutter/material.dart';
  import 'package:flutter_bloc/flutter_bloc.dart';
  import '../bloc/dashboard_bloc.dart';
  import '../bloc/dashboard_state.dart';
  // વિજેટ્સના ઈમ્પોર્ટ્સ
  import '../widgets/activity_timeline_list.dart';
  import '../widgets/business_summary_section.dart';
  import '../widgets/header_widget.dart';
  import '../widgets/quick_actions_grid.dart';
import '../widgets/quick_navigation_grid.dart';

  class DashboardView extends StatelessWidget {
    const DashboardView({super.key});


    @override
    Widget build(BuildContext context) {
      return BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          // ૧. ડેટા લોડ થતો હોય ત્યારે
          // ૧. લોડિંગ અથવા ઇનિશિયલ સ્ટેટ હોય ત્યારે
          if (state is DashboardLoading || state is DashboardInitial) {
          return const Center(child: CircularProgressIndicator());
          }

          // ૨. ડેટા લોડ થઈ જાય ત્યારે (Success)
          // dashboard_screen.dart માં BlocBuilder ની અંદર:
          if (state is DashboardLoaded) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // બધું ડાબી બાજુથી શરૂ થશે
                children: [
                  // ૧. હેડર અને બિઝનેસ સમરી (તમે અગાઉ બનાવેલ)
                  HeaderWidget(businessName: state.businessName),
                  BusinessSummarySection(
                    summaries: state.summaries, // આ રીતે ડેટા પાસ કરો
                    pendingCount: state.pendingCount,
                  ),
                  // ૨. ક્વિક એક્શન ગ્રીડ (Add Entry વગેરે)
                  const QuickActionsGrid(),

                  const SizedBox(height: 24),

                  // --- ૩. MY VENDORS SECTION (આડું સ્ક્રોલ) ---
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("My Vendors", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text("See All", style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 160, // વેન્ડર કાર્ડની હાઈટ
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal, // આડું સ્ક્રોલ કરવા માટે
                      padding: const EdgeInsets.only(left: 16),
                      itemCount: state.vendors.length, // બ્લોક માંથી આવતા વેન્ડર્સ
                      itemBuilder: (context, index) {
                        return VendorListItem(vendor: state.vendors[index]);
                      },
                    ),
                  ),

                  const SizedBox(height: 24),

                  // --- ૪. ACTIVITY TIMELINE SECTION (નીચે આવતું લિસ્ટ) ---
                  const ActivityTimelineSection(), // આ નવું વિજેટ જે આપણે નીચે બનાવ્યું છે

                  const SizedBox(height: 20),

                  const QuickNavigationGrid(), // આ તમારી ૮ આઈકોન વાળી ગ્રીડ છે

                  const SizedBox(height: 40),
                ],
              ),
            );
          }

          // ૩. જો કોઈ એરર આવે તો
          return const Center(child: Text("સમસ્યા આવી છે, ફરી પ્રયાસ કરો."));
        },
      );
    }
  }