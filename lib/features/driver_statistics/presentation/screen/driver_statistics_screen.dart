import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DriverStatisticsScreen extends StatelessWidget {
  const DriverStatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SafeArea(
        child: Container(
          width: 375.w,
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              side: const BorderSide(
                width: 0.50,
                strokeAlign: BorderSide.strokeAlignCenter,
                color: Color(0xFF7B7B7B),
              ),
              borderRadius: BorderRadius.circular(24),
            ),
          ),
          child: Column(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'History of rides',
                    style: TextStyle(
                      color: Color(0xFF6C7380),
                      fontSize: 14,
                      fontFamily: 'IBM Plex Sans',
                      fontWeight: FontWeight.w400,
                      height: 1.43,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: ShapeDecoration(
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(
                            width: 0.50, color: Color(0xFFE9EAEC)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 319,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Trip id',
                                        style: TextStyle(
                                          color: Color(0xFF5A5A5A),
                                          fontSize: 12,
                                          fontFamily: 'IBM Plex Sans',
                                          fontWeight: FontWeight.w400,
                                          height: 1.33,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        '#64247',
                                        style: TextStyle(
                                          color: Color(0xFF5A5A5A),
                                          fontSize: 14,
                                          fontFamily: 'IBM Plex Sans',
                                          fontWeight: FontWeight.w500,
                                          height: 1.43,
                                          letterSpacing: 0.10,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 115),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Date',
                                        style: TextStyle(
                                          color: Color(0xFF5A5A5A),
                                          fontSize: 12,
                                          fontFamily: 'IBM Plex Sans',
                                          fontWeight: FontWeight.w400,
                                          height: 1.33,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        '10 May',
                                        style: TextStyle(
                                          color: Color(0xFF5A5A5A),
                                          fontSize: 14,
                                          fontFamily: 'IBM Plex Sans',
                                          fontWeight: FontWeight.w500,
                                          height: 1.43,
                                          letterSpacing: 0.10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 8),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'From',
                                      style: TextStyle(
                                        color: Color(0xFF5A5A5A),
                                        fontSize: 12,
                                        fontFamily: 'IBM Plex Sans',
                                        fontWeight: FontWeight.w400,
                                        height: 1.33,
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      'Al-jamiliah',
                                      style: TextStyle(
                                        color: Color(0xFF5A5A5A),
                                        fontSize: 14,
                                        fontFamily: 'IBM Plex Sans',
                                        fontWeight: FontWeight.w500,
                                        height: 1.43,
                                        letterSpacing: 0.10,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(width: 97),
                                SizedBox(
                                  width: 73,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'To',
                                        style: TextStyle(
                                          color: Color(0xFF5A5A5A),
                                          fontSize: 12,
                                          fontFamily: 'IBM Plex Sans',
                                          fontWeight: FontWeight.w400,
                                          height: 1.33,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        'Al-shahba',
                                        style: TextStyle(
                                          color: Color(0xFF5A5A5A),
                                          fontSize: 14,
                                          fontFamily: 'IBM Plex Sans',
                                          fontWeight: FontWeight.w500,
                                          height: 1.43,
                                          letterSpacing: 0.10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Container(
                          width: 375.w,
                          decoration: const ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                width: 0.50,
                                strokeAlign: BorderSide.strokeAlignCenter,
                                color: Color(0xFFE9EAEC),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: 375.w,
                          height: 122,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Passengers',
                                style: TextStyle(
                                  color: Color(0xFF5A5A5A),
                                  fontSize: 12,
                                  fontFamily: 'IBM Plex Sans',
                                  fontWeight: FontWeight.w400,
                                  height: 1.33,
                                ),
                              ),
                              const SizedBox(height: 8),
                              SizedBox(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 38,
                                          height: 46,
                                          child: Stack(
                                            children: [
                                              Positioned(
                                                left: 28,
                                                top: 46,
                                                child: Transform(
                                                  transform: Matrix4.identity()
                                                    ..translate(0.0, 0.0)
                                                    ..rotateZ(3.14),
                                                  child: Container(
                                                    width: 18,
                                                    height: 14,
                                                    decoration:
                                                        const ShapeDecoration(
                                                      color: Color(0xFF4252FF),
                                                      shape: StarBorder.polygon(
                                                        sides: 3,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Positioned(
                                                left: 0,
                                                top: 0,
                                                child: Container(
                                                  width: 38,
                                                  height: 38,
                                                  decoration: ShapeDecoration(
                                                    image:
                                                        const DecorationImage(
                                                      image: NetworkImage(
                                                          "https://via.placeholder.com/38x38"),
                                                      fit: BoxFit.fill,
                                                    ),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      side: const BorderSide(
                                                        width: 1.50,
                                                        strokeAlign: BorderSide
                                                            .strokeAlignCenter,
                                                        color:
                                                            Color(0xFF4252FF),
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              30),
                                                    ),
                                                    shadows: const [
                                                      BoxShadow(
                                                        color:
                                                            Color(0x19000000),
                                                        blurRadius: 10,
                                                        offset: Offset(0, 5),
                                                        spreadRadius: 0,
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Container(
                                          width: 38,
                                          height: 38,
                                          decoration: ShapeDecoration(
                                            image: const DecorationImage(
                                              image: NetworkImage(
                                                  "https://via.placeholder.com/38x38"),
                                              fit: BoxFit.fill,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                            ),
                                            shadows: const [
                                              BoxShadow(
                                                color: Color(0x19000000),
                                                blurRadius: 10,
                                                offset: Offset(0, 5),
                                                spreadRadius: 0,
                                              )
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Container(
                                          width: 38,
                                          height: 38,
                                          decoration: ShapeDecoration(
                                            image: const DecorationImage(
                                              image: NetworkImage(
                                                  "https://via.placeholder.com/38x38"),
                                              fit: BoxFit.fill,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                            ),
                                            shadows: const [
                                              BoxShadow(
                                                color: Color(0x19000000),
                                                blurRadius: 10,
                                                offset: Offset(0, 5),
                                                spreadRadius: 0,
                                              )
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Container(
                                          width: 38,
                                          height: 38,
                                          decoration: ShapeDecoration(
                                            image: const DecorationImage(
                                              image: NetworkImage(
                                                  "https://via.placeholder.com/38x38"),
                                              fit: BoxFit.fill,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                            ),
                                            shadows: const [
                                              BoxShadow(
                                                color: Color(0x19000000),
                                                blurRadius: 10,
                                                offset: Offset(0, 5),
                                                spreadRadius: 0,
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    SizedBox(
                                      width: 344,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Container(
                                                width: 38,
                                                height: 38,
                                                decoration: ShapeDecoration(
                                                  image: const DecorationImage(
                                                    image: NetworkImage(
                                                        "https://via.placeholder.com/38x38"),
                                                    fit: BoxFit.fill,
                                                  ),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            30),
                                                  ),
                                                  shadows: const [
                                                    BoxShadow(
                                                      color: Color(0x19000000),
                                                      blurRadius: 10,
                                                      offset: Offset(0, 5),
                                                      spreadRadius: 0,
                                                    )
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              const Column(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        'Brooklyn Simmons',
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF242E42),
                                                          fontSize: 22,
                                                          fontFamily:
                                                              'IBM Plex Sans',
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          height: 1.27,
                                                        ),
                                                      ),
                                                      SizedBox(height: 4),
                                                      Text(
                                                        '+963 987 654 321',
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF6C7380),
                                                          fontSize: 12,
                                                          fontFamily:
                                                              'IBM Plex Sans',
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          height: 1.33,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: ShapeDecoration(
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(
                            width: 0.50, color: Color(0xFFE9EAEC)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 319,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Trip id',
                                        style: TextStyle(
                                          color: Color(0xFF5A5A5A),
                                          fontSize: 12,
                                          fontFamily: 'IBM Plex Sans',
                                          fontWeight: FontWeight.w400,
                                          height: 1.33,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        '#64247',
                                        style: TextStyle(
                                          color: Color(0xFF5A5A5A),
                                          fontSize: 14,
                                          fontFamily: 'IBM Plex Sans',
                                          fontWeight: FontWeight.w500,
                                          height: 1.43,
                                          letterSpacing: 0.10,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 115),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Date',
                                        style: TextStyle(
                                          color: Color(0xFF5A5A5A),
                                          fontSize: 12,
                                          fontFamily: 'IBM Plex Sans',
                                          fontWeight: FontWeight.w400,
                                          height: 1.33,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        '10 May',
                                        style: TextStyle(
                                          color: Color(0xFF5A5A5A),
                                          fontSize: 14,
                                          fontFamily: 'IBM Plex Sans',
                                          fontWeight: FontWeight.w500,
                                          height: 1.43,
                                          letterSpacing: 0.10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 8),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'From',
                                      style: TextStyle(
                                        color: Color(0xFF5A5A5A),
                                        fontSize: 12,
                                        fontFamily: 'IBM Plex Sans',
                                        fontWeight: FontWeight.w400,
                                        height: 1.33,
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      'Al-jamiliah',
                                      style: TextStyle(
                                        color: Color(0xFF5A5A5A),
                                        fontSize: 14,
                                        fontFamily: 'IBM Plex Sans',
                                        fontWeight: FontWeight.w500,
                                        height: 1.43,
                                        letterSpacing: 0.10,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(width: 97),
                                SizedBox(
                                  width: 73,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'To',
                                        style: TextStyle(
                                          color: Color(0xFF5A5A5A),
                                          fontSize: 12,
                                          fontFamily: 'IBM Plex Sans',
                                          fontWeight: FontWeight.w400,
                                          height: 1.33,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        'Al-shahba',
                                        style: TextStyle(
                                          color: Color(0xFF5A5A5A),
                                          fontSize: 14,
                                          fontFamily: 'IBM Plex Sans',
                                          fontWeight: FontWeight.w500,
                                          height: 1.43,
                                          letterSpacing: 0.10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Container(
                          width: 375.w,
                          decoration: const ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                width: 0.50,
                                strokeAlign: BorderSide.strokeAlignCenter,
                                color: Color(0xFFE9EAEC),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: 375.w,
                          height: 122,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Passengers',
                                style: TextStyle(
                                  color: Color(0xFF5A5A5A),
                                  fontSize: 12,
                                  fontFamily: 'IBM Plex Sans',
                                  fontWeight: FontWeight.w400,
                                  height: 1.33,
                                ),
                              ),
                              const SizedBox(height: 8),
                              SizedBox(
                                height: 98,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 38,
                                          height: 46,
                                          child: Stack(
                                            children: [
                                              Positioned(
                                                left: 28,
                                                top: 46,
                                                child: Transform(
                                                  transform: Matrix4.identity()
                                                    ..translate(0.0, 0.0)
                                                    ..rotateZ(3.14),
                                                  child: Container(
                                                    width: 18,
                                                    height: 14,
                                                    decoration:
                                                        const ShapeDecoration(
                                                      color: Color(0xFF4252FF),
                                                      shape: StarBorder.polygon(
                                                        sides: 3,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Positioned(
                                                left: 0,
                                                top: 0,
                                                child: Container(
                                                  width: 38,
                                                  height: 38,
                                                  decoration: ShapeDecoration(
                                                    image:
                                                        const DecorationImage(
                                                      image: NetworkImage(
                                                          "https://via.placeholder.com/38x38"),
                                                      fit: BoxFit.fill,
                                                    ),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      side: const BorderSide(
                                                        width: 1.50,
                                                        strokeAlign: BorderSide
                                                            .strokeAlignCenter,
                                                        color:
                                                            Color(0xFF4252FF),
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              30),
                                                    ),
                                                    shadows: const [
                                                      BoxShadow(
                                                        color:
                                                            Color(0x19000000),
                                                        blurRadius: 10,
                                                        offset: Offset(0, 5),
                                                        spreadRadius: 0,
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Container(
                                          width: 38,
                                          height: 38,
                                          decoration: ShapeDecoration(
                                            image: const DecorationImage(
                                              image: NetworkImage(
                                                  "https://via.placeholder.com/38x38"),
                                              fit: BoxFit.fill,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                            ),
                                            shadows: const [
                                              BoxShadow(
                                                color: Color(0x19000000),
                                                blurRadius: 10,
                                                offset: Offset(0, 5),
                                                spreadRadius: 0,
                                              )
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Container(
                                          width: 38,
                                          height: 38,
                                          decoration: ShapeDecoration(
                                            image: const DecorationImage(
                                              image: NetworkImage(
                                                  "https://via.placeholder.com/38x38"),
                                              fit: BoxFit.fill,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                            ),
                                            shadows: const [
                                              BoxShadow(
                                                color: Color(0x19000000),
                                                blurRadius: 10,
                                                offset: Offset(0, 5),
                                                spreadRadius: 0,
                                              )
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Container(
                                          width: 38,
                                          height: 38,
                                          decoration: ShapeDecoration(
                                            image: const DecorationImage(
                                              image: NetworkImage(
                                                  "https://via.placeholder.com/38x38"),
                                              fit: BoxFit.fill,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                            ),
                                            shadows: const [
                                              BoxShadow(
                                                color: Color(0x19000000),
                                                blurRadius: 10,
                                                offset: Offset(0, 5),
                                                spreadRadius: 0,
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    SizedBox(
                                      width: 344,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Container(
                                                width: 38,
                                                height: 38,
                                                decoration: ShapeDecoration(
                                                  image: const DecorationImage(
                                                    image: NetworkImage(
                                                        "https://via.placeholder.com/38x38"),
                                                    fit: BoxFit.fill,
                                                  ),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            30),
                                                  ),
                                                  shadows: const [
                                                    BoxShadow(
                                                      color: Color(0x19000000),
                                                      blurRadius: 10,
                                                      offset: Offset(0, 5),
                                                      spreadRadius: 0,
                                                    )
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              const Column(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        'Wade Warren',
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF242E42),
                                                          fontSize: 22,
                                                          fontFamily:
                                                              'IBM Plex Sans',
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          height: 1.27,
                                                        ),
                                                      ),
                                                      SizedBox(height: 4),
                                                      Text(
                                                        '+963 987 654 321',
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF6C7380),
                                                          fontSize: 12,
                                                          fontFamily:
                                                              'IBM Plex Sans',
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          height: 1.33,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 343,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 15),
                    clipBehavior: Clip.antiAlias,
                    decoration: ShapeDecoration(
                      color: const Color(0xFFE9EAEC),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'My points',
                          style: TextStyle(
                            color: Color(0xFF242E42),
                            fontSize: 16,
                            fontFamily: 'IBM Plex Sans',
                            fontWeight: FontWeight.w400,
                            height: 1.50,
                          ),
                        ),
                        SizedBox(width: 157),
                        Text(
                          '2500',
                          style: TextStyle(
                            color: Color(0xFF4252FF),
                            fontSize: 22,
                            fontFamily: 'IBM Plex Sans',
                            fontWeight: FontWeight.w400,
                            height: 1.27,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 375.w,
                    height: 56,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 16),
                    decoration: ShapeDecoration(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Withdraw points',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF4252FF),
                            fontSize: 16,
                            fontFamily: 'IBM Plex Sans',
                            fontWeight: FontWeight.w500,
                            height: 1.50,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
