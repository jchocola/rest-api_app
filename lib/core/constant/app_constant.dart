// ignore_for_file: constant_identifier_names

import 'package:flutter/cupertino.dart';

class AppConstant {
  static const double drawerWidthFactor = 0.75;

  static const double appPadding = 10.0;

  static const double appbarHeight = 50;

  static const String emptyImageUrl = 'assets/empty.png';

  static const Duration errorToastDuration = Duration(seconds: 10);

  // TABS INDEX VALUES
  static const String tab_query = 'query';
  static const String tab_headers = 'headers';
  static const String tab_auth = 'auth';
  static const String tab_body = 'body';

  // AUTH INDEX VALUES
  static const String tab_none = 'none';
  static const String tab_basic = 'basic';
  static const String tab_bearer = 'bearer';
  static const String tab_oauth2 = 'oauth2';

  // BODY INDEX VALUES
  static const String tab_json = 'json';
  static const String tab_xml = 'xml';

  // RESPONSE INDEX VALUES
  static const String tab_response = 'response';
  static const String tab_cookies = 'cookies';
  static const String tab_request_params = 'request_params';

  static const String tab_requests = 'requests';

  static const titleCardStyle = TextStyle(fontSize: 16);
}
