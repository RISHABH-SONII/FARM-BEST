
import 'package:bakulfresh/utils/routes.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/cupertino.dart';

class DynamicLinkProvider {

  Future<String> createReferalLink(String refcode) async {
    final url = "https://play.google.com/store/apps/details?id=com.farmsbest&pcampaignid=web_share";
    // final url = "https://bakulfresh.page.link/?referalCode=$refcode";
    final DynamicLinkParameters parameters = DynamicLinkParameters(
      uriPrefix: 'https://bakulfresh.page.link',
      link: Uri.parse(url),
      androidParameters: AndroidParameters(
        packageName: 'com.farmsbest',
        minimumVersion: 0,
        fallbackUrl: Uri.parse("https://play.google.com/store/apps/details?id=com.farmsbest")
      ),
      iosParameters: const IOSParameters(
        bundleId: 'com.farmsbest',
        appStoreId: "6446948918",
        minimumVersion: '0',
      ),
    );
    final FirebaseDynamicLinks link = FirebaseDynamicLinks.instance;
    final refLink = await link.buildShortLink(parameters);
    return refLink.shortUrl.toString();
  }

  void initDynamicLink(BuildContext context, ValueChanged<String>? code) async {
    //if app is killed
    final PendingDynamicLinkData? initialLink =
    await FirebaseDynamicLinks.instance.getInitialLink();
    if (initialLink != null) {
      Uri deepLink = initialLink.link;
      var refcode = deepLink.queryParameters["referalCode"];
      if (refcode != null) {
        print("referalCode new 1: $refcode");
        code!(refcode);
      }
    }

    //if app is in background
    FirebaseDynamicLinks.instance.onLink.listen((pendingDynamicLinkData) {
      final Uri deepLink = pendingDynamicLinkData.link;
      var refcode = deepLink.queryParameters["referalCode"];
      if (refcode != null) {
        print("referalCode new 2: $refcode");
        code!(refcode);
      }
      },
    );

  }

}