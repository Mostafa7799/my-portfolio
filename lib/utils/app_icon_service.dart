import 'dart:convert';

import 'package:http/http.dart' as http;

/// Extracts the numeric App Store ID from an App Store URL.
/// e.g. "https://apps.apple.com/us/app/nextapp-ecs/id6449401732" → "6449401732"
String? extractAppStoreId(String url) {
  final match = RegExp(r'/id(\d+)').firstMatch(url);
  return match?.group(1);
}

/// Extracts the two-letter storefront code from an App Store URL if present.
String? _extractCountry(String url) {
  return RegExp(r'apps\.apple\.com/([a-z]{2})/').firstMatch(url)?.group(1);
}

/// Fetches the artwork URL (512×512) from the iTunes Lookup API.
/// Returns null on any error.
Future<String?> fetchItunesArtwork(String appStoreUrl) async {
  final id = extractAppStoreId(appStoreUrl);
  if (id == null) return null;
  final country = _extractCountry(appStoreUrl);
  final queries = <String>[
    if (country != null) 'https://itunes.apple.com/lookup?id=$id&country=$country',
    'https://itunes.apple.com/lookup?id=$id',
    if (country != 'eg') 'https://itunes.apple.com/lookup?id=$id&country=eg',
  ];
  for (final raw in queries) {
    try {
      final response =
          await http.get(Uri.parse(raw)).timeout(const Duration(seconds: 8));
      if (response.statusCode != 200) continue;
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      final results = json['results'] as List<dynamic>?;
      if (results != null && results.isNotEmpty) {
        final art = results.first['artworkUrl512'] as String?;
        if (art != null) return art;
      }
    } catch (_) {
      // Try next fallback storefront.
    }
  }
  return null;
}
