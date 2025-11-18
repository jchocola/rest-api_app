import 'package:api_client/core/constant/app_constant.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class EmptyWidget extends StatelessWidget {
  const EmptyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Lottie.asset('assets/empty.json')
          // Image.asset(
          //   AppConstant.emptyImageUrl,
          //   // width: size.width ,
          //   // height: size.width,
          // ),
        ],
      ),
    );
  }
}
