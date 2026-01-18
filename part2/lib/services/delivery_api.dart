import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/delivery.dart';

class DeliveryApi {
  //Free MOCKY URL 
  static const String apiUrl =
      "https://mocki.io/v1/3fb43b0e-bea9-461f-803b-e818cdf8a228"; 

  // Fetch delivery data from API and return as a list of DeliveryData
  static Future<List<DeliveryData>> fetchDeliveries() async {
    final res = await http.get(Uri.parse(apiUrl));

    if (res.statusCode != 200) { // Check if the request was successful 
      throw Exception("API error: ${res.statusCode}");
    }

    final decoded = jsonDecode(res.body);

    // API returns ONE object → wrap it into a list
    if (decoded is Map<String, dynamic>) {
      return [DeliveryData.fromJson(decoded)];
    }

    throw Exception("Unexpected API format");
  }
}
