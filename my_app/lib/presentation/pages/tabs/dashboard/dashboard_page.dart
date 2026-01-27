import 'package:flutter/material.dart';
import 'widgets/dashboard_header.dart';
import '../profile/widgets/profile_post_composer.dart';
import '../profile/widgets/profile_post_list.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // return const Center(child: Text('Dashboard'));
    return Container(
      color: Colors.white,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            children: [
              DashboardHeader(),
              SizedBox(height: 16),
              Divider(height: 1),
              ProfilePostComposer(),
              SizedBox(height: 16),
              Divider(height: 1),
              ProfilePostList(),
            ],
          ),
        ),
      ),
    );
  }
}
