import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'https://api.apilayer.com/exchangerates_data/latest';
  final String apiKey = 'Kw1b0QLDYMPqx3OIne1HpwFrK1gvvcXU';

  Future<List<String>> fetchAvailableCurrencies() async {
    final url = Uri.parse('$baseUrl?base=NGN');

    try {
      final headers = {
        'apikey': apiKey,
      };
      final response = await http.get(url, headers: headers);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        List<String> currencies = List<String>.from(data['rates'].keys);
        return currencies;
      } else {
        throw Exception('Failed to load currencies');
      }
    } catch (e) {
      throw Exception('Error fetching currencies: $e');
    }
  }

  Future<double> getRate(String fromCurrency, String toCurrency) async {
    final url = Uri.parse('$baseUrl?base=$fromCurrency&symbols=$toCurrency'); // Fetch exchange rate between two currencies

    try {
      final headers = {
        'apikey': apiKey,
      };
      final response = await http.get(url, headers: headers);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        double rate = data['rates'][toCurrency];
        return rate;
      } else {
        throw Exception('Failed to load exchange rate');
      }
    } catch (e) {
      // Handle any errors that occur during the API request
      throw Exception('$e');
    }
  }
  Future<Map<String, double>> getAllRates(String fromCurrency) async {
    final url = Uri.parse('$baseUrl?base=$fromCurrency'); // Fetch exchange rate between two currencies

    try {
      final headers = {
        'apikey': apiKey,
      };
      final response = await http.get(url, headers: headers);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final rates = data['rates'] as Map<String, dynamic>; // 'rates' is a Map<String, dynamic>

        // Convert Map<String, dynamic> to Map<String, double>
        final Map<String, double> rateMap = {};
        rates.forEach((key, value) {
          if (value is num) {
            rateMap[key] = value.toDouble(); // Ensure the value is a double
          }
        });

        return rateMap; // Return Map<String, double>
      } else {
        throw Exception('Failed to load exchange rates');
      }
    } catch (e) {
      throw Exception('Error fetching exchange rates: $e');
    }
  }


}
