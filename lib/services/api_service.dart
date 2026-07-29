import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/attraction.dart';

class ApiService {
  static String get _baseUrl {
    if (kIsWeb || defaultTargetPlatform == TargetPlatform.windows) {
      return 'http://localhost:8080';
    }
    // 在 Android 模拟器上使用 10.0.2.2 访问宿主机
    return 'http://10.0.2.2:8080';
  }

  final http.Client _client = http.Client();

  Future<List<Attraction>> getAttractionsByCity(
    String city, {
    String? country,
    String? district,
    String? category,
    String? keyword,
    int page = 0,
    int size = 20,
  }) async {
    try {
      final buffer = StringBuffer('$_baseUrl/api/attractions?');
      if (country != null) {
        buffer.write('country=${Uri.encodeComponent(country)}&');
      }
      buffer.write('city=${Uri.encodeComponent(city)}&');
      if (district != null) {
        buffer.write('district=${Uri.encodeComponent(district)}&');
      }
      if (category != null) {
        buffer.write('category=${Uri.encodeComponent(category)}&');
      }
      if (keyword != null) {
        buffer.write('keyword=${Uri.encodeComponent(keyword)}&');
      }
      buffer.write('page=$page&size=$size');
      final url = buffer.toString();

      debugPrint('API请求: $url');

      final response = await _client
          .get(Uri.parse(url), headers: {'Content-Type': 'application/json'})
          .timeout(const Duration(seconds: 10));

      debugPrint('API响应状态: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final code = data['code'];
        if (code == 200) {
          final apiResponse = data['data'] as Map<String, dynamic>?;
          if (apiResponse != null) {
            final attractionPage = AttractionPage.fromJson(apiResponse);
            debugPrint('解析到景点数量: ${attractionPage.attractions.length}');
            return attractionPage.attractions;
          }
          return [];
        } else {
          throw Exception('API错误: ${data['message']}');
        }
      } else {
        throw Exception('Failed to load attractions: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('API请求失败: $e');
      rethrow;
    }
  }

  Future<List<Attraction>> getPopularAttractions() async {
    try {
      final response = await _client.get(
        Uri.parse('$_baseUrl/api/attractions/popular'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final listData = data['data'] as List<dynamic>? ?? [];
        return listData
            .map((e) => Attraction.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(
          'Failed to load popular attractions: ${response.statusCode}',
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<Attraction?> getAttractionById(int id) async {
    try {
      final response = await _client.get(
        Uri.parse('$_baseUrl/api/attractions/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final attractionData = data['data'] as Map<String, dynamic>?;
        if (attractionData != null) {
          return Attraction.fromJson(attractionData);
        }
        return null;
      } else {
        throw Exception('Failed to load attraction: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<String>> getCategories(String city, {String? country}) async {
    try {
      final buffer = StringBuffer('$_baseUrl/api/attractions/categories?');
      if (country != null) {
        buffer.write('country=${Uri.encodeComponent(country)}&');
      }
      buffer.write('city=${Uri.encodeComponent(city)}');

      final response = await _client.get(
        Uri.parse(buffer.toString()),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final listData = data['data'] as List<dynamic>? ?? [];
        return listData.map((e) => e.toString()).toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  /// 通过图片识别景点
  Future<List<Attraction>> recognizeAttractionsFromImage(
    String base64Image,
  ) async {
    try {
      final response = await _client
          .post(
            Uri.parse('$_baseUrl/api/attractions/recognize'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({'image': base64Image}),
          )
          .timeout(const Duration(seconds: 30));

      debugPrint('图片识别API响应状态: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final code = data['code'];
        if (code == 200) {
          final listData = data['data'] as List<dynamic>? ?? [];
          return listData
              .map((e) => Attraction.fromJson(e as Map<String, dynamic>))
              .toList();
        } else {
          throw Exception('API错误: ${data['message']}');
        }
      } else {
        throw Exception(
          'Failed to recognize attractions: ${response.statusCode}',
        );
      }
    } catch (e) {
      debugPrint('图片识别API请求失败: $e');
      rethrow;
    }
  }

  /// 路线规划：根据坐标列表计算各段距离和时间
  Future<Map<String, dynamic>> planRoute(
    List<Map<String, double>> coordinates, {
    String transportMode = 'driving',
  }) async {
    try {
      final response = await _client
          .post(
            Uri.parse('$_baseUrl/api/route/plan'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({
              'coordinates': coordinates,
              'transportMode': transportMode,
            }),
          )
          .timeout(const Duration(seconds: 30));

      debugPrint('路线规划API响应状态: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final code = data['code'];
        if (code == 200) {
          return data['data'] as Map<String, dynamic>;
        } else {
          throw Exception('API错误: ${data['message']}');
        }
      } else {
        throw Exception('Failed to plan route: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('路线规划API请求失败: $e');
      rethrow;
    }
  }
}
