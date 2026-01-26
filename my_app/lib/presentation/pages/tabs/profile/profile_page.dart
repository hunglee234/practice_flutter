import 'package:flutter/material.dart';
import 'widgets/profile_cover.dart';
import 'widgets/profile_avatar.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_action_buttons.dart';
import 'widgets/profile_menu.dart';
import 'widgets/profile_post_composer.dart';
import 'widgets/profile_post_list.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            children: const [
              ProfileCover(),
              ProfileAvatar(),
              SizedBox(height: 8),
              ProfileHeader(),
              SizedBox(height: 12),
              ProfileActionButtons(),
              SizedBox(height: 16),
              Divider(height: 1),
              ProfileMenu(),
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
