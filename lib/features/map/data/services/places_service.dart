
import 'dart:convert';
import 'package:http/http.dart' as http;

class AutocompletePrediction {
  final String description;
  final String placeId;

  AutocompletePrediction({required this.description, required this.placeId});

  factory AutocompletePrediction.fromJson(Map<String, dynamic> json) {
    return AutocompletePrediction(
      description: json['description'] as String,
      placeId: json['place_id'] as String,
    );
  }
}

class PlacesService {
  final String _apiKey = 'AIzaSyDhbY484NXhQHuIWzIy5U0sd_jVq8SlcSI';
  final String _sessionToken = 'some_random_session_token'; // Should be generated per session

  Future<List<AutocompletePrediction>> getAutocomplete(String input) async {
    if (input.isEmpty) {
      return [];
    }

    final String url = 
        'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&key=$_apiKey&sessiontoken=$_sessionToken';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        if (jsonResponse['status'] == 'OK') {
          final predictions = (jsonResponse['predictions'] as List)
              .map((p) => AutocompletePrediction.fromJson(p))
              .toList();
          return predictions;
        } else {
          print('Places API Error: ${jsonResponse['status']}');
          return [];
        }
      } else {
        print('HTTP Error: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Error getting autocomplete: $e');
      return [];
    }
  }
}
