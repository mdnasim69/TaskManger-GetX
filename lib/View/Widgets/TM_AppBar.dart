import 'package:flutter/material.dart';
import 'package:taskmanager/View/Screens/UpdateProfile.dart';

import '../../App/AppColors.dart';

class TM_AppBar extends StatelessWidget implements PreferredSizeWidget {
  const TM_AppBar({super.key,  this.ShowUpdateProfile=true});

  final bool ShowUpdateProfile ;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.themeColors1,
      title: GestureDetector(
        onTap: () {
          ShowUpdateProfile?
          Navigator.pushNamed(context, UpdateProfileScreen.name):null;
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
                  "md nasim",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.w500),
                ),
                Text(
                  "mdnasimnasim2007@gmail.com",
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
          onPressed: () {},
          icon: Icon(Icons.logout, color: Colors.black),
        ),
      ],
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(55);
}
