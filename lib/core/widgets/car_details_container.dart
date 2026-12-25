import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/const_assets.dart';

class CarDetailsContainer extends StatelessWidget {
  const CarDetailsContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 60.w,
          height: 60.w,
          padding: const EdgeInsets.only(
            top: 6,
            left: 14.59,
            right: 15.51,
            bottom: 5.54,
          ),
          clipBehavior: Clip.antiAlias,
          decoration: const BoxDecoration(),
          child: SvgPicture.asset(CoreIconAssets.car),
        ),
        const SizedBox(width: 1),
        Expanded(
          child: SizedBox(
            height: 68,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Honda',
                      style: TextStyle(
                        color: Color(0xFF242E42),
                        fontSize: 16,
                        fontFamily: 'IBM Plex Sans',
                        fontWeight: FontWeight.w500,
                        height: 1.50,
                      ),
                    ),
                    Text(
                      '1.2Km away/20 min',
                      style: TextStyle(
                        color: Color(0xFF505868),
                        fontSize: 14,
                        fontFamily: 'IBM Plex Sans',
                        fontWeight: FontWeight.w400,
                        height: 1.43,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 1),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: ShapeDecoration(
                        color: const Color(0xFF9A9FA8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Gray color',
                            style: TextStyle(
                              color: Color(0xFF242E42),
                              fontSize: 16,
                              fontFamily: 'IBM Plex Sans',
                              fontWeight: FontWeight.w500,
                              height: 1.50,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Car no: 21457',
                      style: TextStyle(
                        color: Color(0xFF505868),
                        fontSize: 14,
                        fontFamily: 'IBM Plex Sans',
                        fontWeight: FontWeight.w400,
                        height: 1.43,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
