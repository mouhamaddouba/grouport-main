import 'package:flutter/material.dart';

import '../constants/const_colors.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: const ShapeDecoration(
        color: Colors.white,
        shape: CircleBorder(
          side: BorderSide(color: ColorsManager.primaryBlue),
        ),
      ),
      child: const Icon(Icons.person),
    );
  }
}
