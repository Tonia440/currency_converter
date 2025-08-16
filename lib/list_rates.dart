import 'package:flutter/material.dart';
import 'api_service.dart';

class ListRates extends StatefulWidget {
  const ListRates({super.key});

  @override
  State<ListRates> createState() => _ListRatesState();
}

class _ListRatesState extends State<ListRates> {
  String fromCurrency = 'USD';
  List<String> currencies = [];
  Map<String, double> rates = {};
  final ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _loadCurrencies();
  }

  Future<void> _loadCurrencies() async {
    try {
      List<String> fetchedCurrencies =
      await apiService.fetchAvailableCurrencies();
      setState(() {
        currencies = fetchedCurrencies;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error loading currencies: $e"),
          duration: const Duration(seconds: 3),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> fetchRates(String fromCurrency) async {
    try {
      final rateMap = await apiService.getAllRates(fromCurrency);
      setState(() {
        rates = rateMap;
      });
    } catch (e) {
      print('Error fetching exchange rates: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded,
              color: theme.iconTheme.color),
        ),
        centerTitle: true,
        title: Text(
          'ALL RATES',
          style: theme.textTheme.titleLarge,
        ),
      ),
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'FROM: ',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    letterSpacing: 1.5,
                    fontSize: 20,
                  ),
                ),
                Container(
                  width: 100,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    border: Border.all(
                      color: theme.colorScheme.onSurface,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: DropdownButton<String>(
                      dropdownColor: theme.dialogBackgroundColor,
                      value: fromCurrency,
                      onChanged: (newCurrency) {
                        if (newCurrency != null) {
                          setState(() {
                            fromCurrency = newCurrency;
                            rates = {};
                          });
                          fetchRates(newCurrency);
                        }
                      },
                      items: currencies
                          .map(
                            (currency) => DropdownMenuItem<String>(
                          value: currency,
                          child: Text(
                            currency,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      )
                          .toList(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'RATE TO: ',
              style: theme.textTheme.bodyLarge?.copyWith(fontSize: 20),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: rates.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                itemCount: rates.length,
                itemBuilder: (context, index) {
                  final currency = rates.keys.elementAt(index);
                  final rate = rates[currency]!;
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 70,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: theme.colorScheme.onSurface,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: ListTile(
                          title: Text(
                            currency,
                            style: theme.textTheme.bodyLarge,
                          ),
                          subtitle: Text(
                            rate.toStringAsFixed(3),
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
