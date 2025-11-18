import 'package:api_client/core/constant/app_constant.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ShadDialog(
      title: Text('About us'),
      child: Column(
        children: [
          _info(title: 'Application', value: AppConstant.appName),
          _info(title: 'Developer', value: AppConstant.developerName),
          _info(title: 'Email', value: AppConstant.developerEmail),
          _info(title: 'Version', value: AppConstant.appVersion),
        ],
      ),
    );
  }

  Widget _info({required String title, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [Text(title), Text(value)],
    );
  }
}
