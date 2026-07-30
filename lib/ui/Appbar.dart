import 'package:flutter/material.dart';
import 'package:commerce/widgets/appbar/profile_appbar.dart';

class Header extends StatelessWidget implements PreferredSizeWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.white,
      elevation: 0,
      titleSpacing: 0,
      title: const ProfileAppBar(), 
      
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}