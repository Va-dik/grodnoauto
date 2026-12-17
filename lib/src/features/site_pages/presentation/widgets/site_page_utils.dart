import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';

class SitePageUrlResolver {
  const SitePageUrlResolver();

  String? resolveImage(String? path) {
    if (path == null || path.trim().isEmpty) return null;
    final uri = Uri.tryParse(path);
    if (uri == null) return null;
    if (uri.hasScheme) return uri.toString();
    final siteRoot = Uri.parse(ApiUrlsConstant.baseApiUrl)
        .replace(path: '/', query: null, fragment: null);
    return siteRoot.resolveUri(uri).toString();
  }
}
