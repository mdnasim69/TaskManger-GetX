import 'package:flutter/material.dart';
import 'package:taskmanager/View/Controller/AuthController.dart';
import 'package:taskmanager/View/Screens/SignIn_screen.dart';
import 'package:taskmanager/View/Screens/UpdateProfile.dart';

import '../../App/AppColors.dart';

class TM_AppBar extends StatelessWidget implements PreferredSizeWidget {
  const TM_AppBar({super.key, this.ShowUpdateProfile = true});

  final bool ShowUpdateProfile;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.themeColors1,
      title: GestureDetector(
        onTap: () {
          ShowUpdateProfile
              ? Navigator.pushNamed(context, UpdateProfileScreen.name)
              : null;
        },
        child: Row(
          children: [
            CircleAvatar(),
            SizedBox(width: 8),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${AuthController.user?.firstName} ${AuthController.user?.lastName}",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.w500),
                ),
                Text(
                  AuthController.user!.email,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(color: Colors.brown),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          onPressed: () async {
            await AuthController.ClearToken();
            Navigator.pushNamedAndRemoveUntil(
              context,
              SignInScreen.name,
              (predicate) => false,
            );
          },
          icon: Icon(Icons.logout, color: Colors.black),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(55);
}
