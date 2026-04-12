import 'package:business_diary/src/features/home/bloc/dashboard_state.dart';
import 'package:business_diary/src/features/home/presentation/widgets/vendor_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:business_diary/src/features/home/bloc/dashboard_bloc.dart';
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
        if (state is DashboardLoading || state is DashboardInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is DashboardLoaded) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderWidget(businessName: state.businessName),

              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BusinessSummarySection(
                        summaries: state.summaries,
                        pendingCount: state.pendingCount,
                      ),
                      const QuickActionsGrid(),
                      const SizedBox(height: 24),

                      // --- ૩. MY VENDORS SECTION ---
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "My Vendors",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "See All",
                              style: TextStyle(
                                color: Colors.purple,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 160,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.only(left: 16),
                          itemCount: state.vendors.length,
                          itemBuilder: (context, index) {
                            return VendorListItem(vendor: state.vendors[index]);
                          },
                        ),
                      ),

                      const SizedBox(height: 24),

                      const ActivityTimelineSection(),
                      const SizedBox(height: 20),
                      const QuickNavigationGrid(),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          );
        }

        return const Center(child: Text("સમસ્યા આવી છે, ફરી પ્રયાસ કરો."));
      },
    );
  }
}
