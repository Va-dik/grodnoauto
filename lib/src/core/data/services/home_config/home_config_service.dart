import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';

/// Одна включённая секция главной страницы сайта (`GET /api/home`).
class HomeSection {
  const HomeSection({required this.key, required this.data});

  final String key;
  final Map<String, dynamic> data;
}

/// Секции главной из админки сайта. Недоступность API — null:
/// главная приложения остаётся прежней статичной, ничего не ломается.
class HomeConfigService {
  HomeConfigService._();

  static final HomeConfigService instance = HomeConfigService._();

  Future<List<HomeSection>?>? _loading;
  List<HomeSection>? _cache;

  Future<List<HomeSection>?> sections() {
    final cache = _cache;
    if (cache != null) return Future.value(cache);
    return _loading ??= _fetch().whenComplete(() => _loading = null);
  }

  Future<List<HomeSection>?> _fetch() async {
    try {
      final response = await ApiClient().request(
        endpoint: ApiUrlsConstant.home,
        method: HttpMethodsEnum.get,
      );
      final data = response.data;
      final raw = data is Map ? data['data'] : null;
      final list = raw is Map ? raw['sections'] : null;
      if (list is! List) return null;
      final sections = <HomeSection>[];
      for (final item in list.whereType<Map>()) {
        final key = item['key']?.toString();
        if (key == null || key.isEmpty) continue;
        final sectionData = item['data'];
        sections.add(
          HomeSection(
            key: key,
            data: sectionData is Map
                ? Map<String, dynamic>.from(sectionData)
                : const {},
          ),
        );
      }
      _cache = sections;
      return sections;
    } catch (_) {
      return null;
    }
  }
}

extension HomeSectionsLookup on List<HomeSection> {
  HomeSection? section(String key) {
    for (final section in this) {
      if (section.key == key) return section;
    }
    return null;
  }
}
