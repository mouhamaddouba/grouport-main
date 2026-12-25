import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grouport/core/widgets/rotating_widget.dart';

import '../constants/const_assets.dart';

class LoadingIcon extends StatelessWidget {
  const LoadingIcon({required this.size, this.isLoading = false, Key? key})
      : super(key: key);
  final bool isLoading;
  final double size;

  @override
  Widget build(BuildContext context) {
    return RotatingWidget(
      loading: isLoading,
      size: size,
      child: SvgPicture.asset(
        CoreIconAssets.logo,
      ),
    );
  }
}
