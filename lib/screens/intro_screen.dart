import 'dart:async';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fruit_shop_ui/screens/home_screen.dart';
import 'package:fruit_shop_ui/utils/colors.dart';
import 'package:slide_to_act/slide_to_act.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text(
                "HAY MARKETS",
                style: TextStyle(
                  fontSize: 18.sp,
                  letterSpacing: 0.1,
                  color: kPrimaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(height: 10.h),
               Text(
                "First Online",
                style: TextStyle(
                  fontSize: 60.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                ),
              ),
               Text(
                "Market",
                style: TextStyle(
                  fontSize: 60.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(height: 10.h),
              const Text(
                "Our market always provide fresh items from the local farmers, let's support local with us!",
                style: TextStyle(
                  color: Colors.black54,
                  height: 1.4,
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.40,
                width: MediaQuery.of(context).size.width,
                child: Image.asset("assets/bg.png"),
              ),
              const Spacer(),
              Column(
                children: [
                  SlideAction(
                    borderRadius: 50.r,
                    outerColor: kPrimaryColor,
                    sliderButtonIcon:  Icon(
                      FontAwesomeIcons.arrowRight,
                      size: 20.sp,
                      color: kPrimaryColor,
                    ),
                    text: "SWIPE TO START",
                    textStyle:  TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                    onSubmit: () {
                      Timer(
                        const Duration(milliseconds: 500),
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomeScreen(),
                          ),
                        ),
                      );
                    },
                  ),
                   SizedBox(height: 20.h),
                  RichText(
                    text:  TextSpan(
                      children: [
                        TextSpan(
                          text: "HOW TO SUPPORT ",
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                        TextSpan(
                          text: "LOCAL FARMERS",
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.bold,
                            color: kPrimaryColor,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
