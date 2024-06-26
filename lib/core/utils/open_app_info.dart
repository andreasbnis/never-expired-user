import 'package:url_launcher/url_launcher.dart';

abstract class OpenAppInfo {
  Future<void> openLink({
    required String? url,
  });
}

class OpenAppInfoImpl implements OpenAppInfo {
  const OpenAppInfoImpl();

  @override
  Future<void> openLink({
    required String? url,
  }) async {
    try {
      if (url == null) {
        throw 'Uri is null';
      }
      final uri = Uri.parse(url);
      if (!(await canLaunchUrl(uri))) {
        throw 'Could not launch $uri';
      }

      await launchUrl(
        uri,
      );
    } catch (error) {
      rethrow;
    }
  }
}
