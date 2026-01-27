import 'package:flutter/material.dart';
import 'widgets/dashboard_header.dart';
import '../profile/widgets/profile_post_composer.dart';
import 'widgets/dashboard_tab.dart';
import 'widgets/continue_reading_section.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // return const Center(child: Text('Dashboard'));
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            DashboardHeader(),
            const SizedBox(height: 16),
            const Divider(height: 1),
            ProfilePostComposer(),
            const SizedBox(height: 16),
            const ContinueReadingSection(),
            const SizedBox(height: 16),
            const Divider(height: 1),
            const Expanded(child: DashboardTab()),
          ],
        ),
      ),
    );
  }
}
