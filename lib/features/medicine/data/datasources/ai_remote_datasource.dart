import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../models/ai_summary_dto.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

abstract class AiRemoteDataSource {
  Future<AiSummaryDto> fetchAiSummary({
    required String name,
    required String dosage,
    required String instructions,
  });
  Future<String> chatWithGemini(String message, List<Map<String, String>> history);
}

class AiRemoteDataSourceImpl implements AiRemoteDataSource {
  final Dio dio;
  AiRemoteDataSourceImpl(this.dio);

  String get _apiKey => dotenv.env['GEMINI_API_KEY'] ?? '';
  String get _baseUrl =>
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$_apiKey';

  @override
  Future<AiSummaryDto> fetchAiSummary({
    required String name,
    required String dosage,
    required String instructions,
  }) async {
    if (_apiKey.isEmpty) throw Exception('API Key is missing');

    int retries = 0;
    const maxRetries = 3;

    while (retries <= maxRetries) {
      try {
        debugPrint('📤 Fetching AI summary for: $name (attempt ${retries + 1}/$maxRetries)');
        
        final response = await dio.post(
          _baseUrl,
          data: {
            'contents': [
              {
                'parts': [
                  {
                    'text':
                        'ยา: $name ขนาด $dosage วิธี: $instructions สรุปเป็น JSON ไทย: {"summary":"...","sideEffects":"...","warnings":"...","category":"..."}'
                  }
                ]
              }
            ]
          },
        );

        final String content =
            response.data['candidates'][0]['content']['parts'][0]['text'];
        final cleanJson =
            content.replaceAll('```json', '').replaceAll('```', '').trim();

        final Map<String, dynamic> jsonData = jsonDecode(cleanJson);

        debugPrint('✅ Successfully fetched AI summary for: $name');
        
        return AiSummaryDto(
          summary: jsonData['summary'] ?? '',
          sideEffects: jsonData['sideEffects'] ?? '',
          warnings: jsonData['warnings'] ?? '',
          category: jsonData['category'] ?? '',
        );
      } on DioException catch (e) {
        // Handle rate limiting (429)
        if (e.response?.statusCode == 429) {
          if (retries < maxRetries) {
            final delaySeconds = 2 * (1 << retries);
            debugPrint('⏳ Rate limited (429). Retrying in ${delaySeconds}s...');
            await Future.delayed(Duration(seconds: delaySeconds));
            retries++;
            continue;
          } else {
            debugPrint('❌ Rate limited after $maxRetries retries');
            throw Exception('Rate limited: Too many requests');
          }
        }
        debugPrint('❌ Error fetching AI summary: ${e.message}');
        rethrow;
      } catch (e) {
        debugPrint('❌ Error fetching AI summary: $e');
        rethrow;
      }
    }
    
    throw Exception('Failed to fetch AI summary after retries');
  }

  @override
  Future<String> chatWithGemini(
      String message, List<Map<String, String>> history) async {
    if (_apiKey.isEmpty) {
      debugPrint('❌ API Key is missing!');
      return 'กรุณาตั้งค่า API Key ในหน้าตั้งค่าก่อนใช้งานครับ';
    }

    // จำกัดแค่ 4 ข้อความล่าสุดเพื่อลด quota
    final recentHistory =
        history.length > 4 ? history.sublist(history.length - 4) : history;

    final contents = recentHistory
        .map((e) => {
              'role': e['role'] == 'user' ? 'user' : 'model',
              'parts': [
                {'text': e['message']}
              ]
            })
        .toList();

    contents.add({
      'role': 'user',
      'parts': [
        {'text': message}
      ]
    });

    // Retry logic with exponential backoff for rate limiting
    int retries = 0;
    const maxRetries = 3;
    
    while (retries <= maxRetries) {
      try {
        debugPrint('📤 Sending message to Gemini API (attempt ${retries + 1}/$maxRetries): $message');
        debugPrint('🔑 API Key present: ${_apiKey.isNotEmpty}');
        
        final response = await dio.post(
          _baseUrl,
          data: {'contents': contents},
        );
        
        debugPrint('✅ Response status: ${response.statusCode}');
        final result = response.data['candidates'][0]['content']['parts'][0]['text'];
        debugPrint('📥 Got response from AI: ${result.substring(0, 50)}...');
        return result;
      } on DioException catch (e) {
        // Handle rate limiting (429)
        if (e.response?.statusCode == 429) {
          if (retries < maxRetries) {
            // Exponential backoff: 2s, 4s, 8s
            final delaySeconds = 2 * (1 << retries); // 2^retries * 2
            debugPrint('⏳ Rate limited (429). Retrying in ${delaySeconds}s... (attempt ${retries + 1}/$maxRetries)');
            await Future.delayed(Duration(seconds: delaySeconds));
            retries++;
            continue;
          } else {
            debugPrint('❌ Rate limited after $maxRetries retries');
            return 'ขออภัยครับ ตอนนี้มีผู้ใช้ AI มากเกินไป กรุณาลองใหม่ในอีกสักครู่ครับ';
          }
        }
        
        debugPrint('❌ DioException: ${e.message}');
        debugPrint('❌ Response: ${e.response?.data}');
        debugPrint('❌ Status Code: ${e.response?.statusCode}');
        return 'ขออภัยครับ เกิดข้อผิดพลาดในการเชื่อมต่อกับ AI: ${e.message}';
      } catch (e) {
        debugPrint('❌ General Error: $e');
        return 'ขออภัยครับ เกิดข้อผิดพลาดในการเชื่อมต่อกับ AI: $e';
      }
    }
    
    return 'ขออภัยครับ เกิดข้อผิดพลาดในการเชื่อมต่อกับ AI';
  }
}