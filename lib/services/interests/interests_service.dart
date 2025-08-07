import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:stivy/Api/ApiConfig.dart';
import 'package:stivy/models/interest/interests_model.dart';

class InterestService {
  Future<List<Interest>> fetchInterests() async {
try {
    final response = await http.get(Uri.parse('${ApiConfig.apiBaseUrl}/interests'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ).timeout(Duration(seconds: 10));
  
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Interest.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load interests: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching interests: $e');
      throw Exception('Failed to load interests');
    }
  }
}