
import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;

import 'recipe.dart';
import 'recipeService.dart';

class FatSecretService implements RecipeService {
  final String consumerKey;
  final String consumerSecret;

  FatSecretService({
    required this.consumerKey,
    required this.consumerSecret,
  });

  static const String _baseUrl =
      'https://platform.fatsecret.com/rest/server.api';

  static const int pageSize = 10;

  // RFC 3986 encoding required by OAuth 1.0.
  String _encode(String input) {
    final buffer = StringBuffer();

    for (final byte in utf8.encode(input)) {
      final isUnreserved =
          (byte >= 65 && byte <= 90) ||
          (byte >= 97 && byte <= 122) ||
          (byte >= 48 && byte <= 57) ||
          byte == 45 ||
          byte == 46 ||
          byte == 95 ||
          byte == 126;

      if (isUnreserved) {
        buffer.writeCharCode(byte);
      } else {
        buffer.write('%');
        buffer.write(
          byte.toRadixString(16).toUpperCase().padLeft(2, '0'),
        );
      }
    }

    return buffer.toString();
  }

  Future<Map<String, dynamic>> _request(
    Map<String, String> apiParameters,
  ) async {
    if (consumerKey.trim().isEmpty ||
        consumerSecret.trim().isEmpty) {
      throw StateError(
        'Missing FatSecret credentials in API_config.json',
      );
    }

    final random = Random.secure();
    final nonceBytes = List<int>.generate(
      16,
      (_) => random.nextInt(256),
    );

    final parameters = <String, String>{
      ...apiParameters,
      'oauth_consumer_key': consumerKey,
      'oauth_nonce':
          base64Url.encode(nonceBytes).replaceAll('=', ''),
      'oauth_signature_method': 'HMAC-SHA1',
      'oauth_timestamp':
          '${DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000}',
      'oauth_version': '1.0',
    };

    // Normalize and sort all request parameters.
    final pairs = parameters.entries.map((entry) {
      return '${_encode(entry.key)}=${_encode(entry.value)}';
    }).toList()
      ..sort();

    final normalized = pairs.join('&');

    final signatureBase =
        'GET&${_encode(_baseUrl)}&${_encode(normalized)}';

    final signingKey = '${_encode(consumerSecret)}&';

    final signature = base64.encode(
      Hmac(
        sha1,
        utf8.encode(signingKey),
      ).convert(utf8.encode(signatureBase)).bytes,
    );

    final url = Uri.parse(_baseUrl).replace(
      queryParameters: {
        ...parameters,
        'oauth_signature': signature,
      },
    );

    final response = await http.get(url).timeout(
      const Duration(seconds: 20),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'FatSecret HTTP error: ${response.statusCode}',
      );
    }

    final decoded = jsonDecode(response.body);

    if (decoded is! Map) {
      throw const FormatException(
        'Invalid FatSecret response',
      );
    }

    final data = Map<String, dynamic>.from(decoded);

    if (data['error'] != null) {
      final error = data['error'];
      final message = error is Map
          ? error['message']?.toString()
          : error.toString();

      throw Exception('FatSecret: $message');
    }

    return data;
  }

  @override
  Future<List<Recipe>> getRecipes({int page = 0}) async {
    if (page < 0) {
      throw ArgumentError('Page cannot be negative');
    }


    print('pageNumber = $page');
    print('pageSize = $pageSize');


    final data = await _request({
      'method': 'recipes.search.v3',
      'format': 'json',
      'max_results': '$pageSize',
      'page_number': '$page',
    });

    final recipesData = data['recipes'];

    if (recipesData is! Map) {
      return [];
    }

    final rawRecipes = recipesData['recipe'];

    if (rawRecipes == null) return [];

    final items = rawRecipes is List
        ? rawRecipes
        : [rawRecipes];

    return items
        .whereType<Map>()
        .map(
          (item) => Recipe.fromFatSecret(
            Map<String, dynamic>.from(item),
          ),
        )
        .toList();
  }

  Future<Recipe> getRecipeById(String id) async {
    final data = await _request({
      'method': 'recipe.get.v2',
      'format': 'json',
      'recipe_id': id,
    });

    if (data['recipe'] is! Map) {
      throw const FormatException(
        'Recipe details not found',
      );
    }

    return Recipe.fromFatSecret(
      Map<String, dynamic>.from(data['recipe'] as Map),
    );
  }
}
