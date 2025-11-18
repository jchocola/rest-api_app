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

  static const String shareAppInfo = """
  Hey! Check out API Client - it's revolutionized how I test APIs! 🌟

Why I love it:
✅ Test APIs anywhere, anytime
✅ All auth types covered
✅ Clean response formatting
✅ My data stays secure
✅ Works without internet

Game-changer for developers! Try it 👇
""";

  static const String thanksForSharing = 'Thank you for sharing our application!';

  static const String rateUs =
      'https://play.google.com/store/apps/dev?id=6563729752241674835';

  static const String privacyPolicy =
      'https://www.freeprivacypolicy.com/live/29bf2ae1-739e-4f32-86ba-46839f5ccd21';

  static const String developerName = 'Nguen T.B';
  static const String developerEmail = 'bak_nguen@vk.com';

  static const String appVersion = '1.0.0';

  static const String appName = 'REST API Client';
}
