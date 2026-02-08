import 'package:dio/dio.dart';
import '../models/quote_model.dart';

class QuoteService {
  final Dio _dio = Dio();
  final String _baseUrl = 'https://zenquotes.io/api/random';

  Future<QuoteModel?> fetchRandomQuote() async {
    try {
      final response = await _dio.get(_baseUrl);

      if (response.statusCode == 200 && response.data is List) {
        return QuoteModel.fromJson(response.data[0]);
      }
      return null;
    } catch (e) {
      return QuoteModel(text: "Stay hungry, stay foolish.", author: "Steve Jobs");
    }
  }
}