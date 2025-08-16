import 'package:flutter/material.dart';
import 'api_service.dart';

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  String fromCurrency = 'USD';
  String toCurrency = 'EUR';
  double rate = 0.0;
  double total = 0.0;
  TextEditingController amountController = TextEditingController();
  List<String> currencies = [];
  final ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _loadCurrencies();
  }

  // Load available currencies when the page loads
  Future<void> _loadCurrencies() async {
    try {
      List<String> fetchedCurrencies = await apiService.fetchAvailableCurrencies();
      setState(() {
        currencies = fetchedCurrencies;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error loading currencies: $e"),
            duration: Duration(seconds: 3),
            backgroundColor: Colors.red,
          )
      );
    }
  }

  // Get the exchange rate between the selected currencies
  Future<void> _getRate() async {
    try {
      double fetchedRate = await apiService.getRate(fromCurrency, toCurrency);
      setState(() {
        rate = fetchedRate;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text("Error getting rate: $e"),
            duration: Duration(seconds: 3),
            backgroundColor: Colors.red),
      );
    }
  }

  // Convert the entered amount using the exchange rate
  void _convert() {
    if (amountController.text.isNotEmpty) {
      double amount = double.parse(amountController.text);
      setState(() {
        total = amount * rate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        leading: IconButton(
            onPressed: (){
              Navigator.pop(context);
            }, 
            icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white,)
        ),
          centerTitle: true,
          backgroundColor: Colors.black,
          title: Text('CURRENCY CONVERTER', style: TextStyle(color: Colors.white),)
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Icon(
                  Icons.currency_exchange,
                  color: Colors.white,
                  size: 120,
                ),
              ),
              SizedBox(height: 30,),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        style: TextStyle(color: Colors.white),
                        controller: amountController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.white, width: 2),
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.white, width: 3),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            labelText: 'Amount',
                            labelStyle: TextStyle(
                                color: Colors.white
                            )
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Container(
                      width: 100,
                      height: 49,
                      decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border.all(
                              color: Colors.white,
                              width: 2
                          ),
                          borderRadius: BorderRadius.circular(10)
                      ),
                      child: Center(
                        child: DropdownButton<String>(
                          dropdownColor: Colors.grey.shade900,
                          value: fromCurrency,
                          items: currencies.map((currency) {
                            return DropdownMenuItem<String>(
                              value: currency,
                              child: Text(currency, style: TextStyle(color: Colors.white),),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              fromCurrency = value!;
                            });
                            _getRate();
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 49,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.white,
                              width: 2,
                            )
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 10, left: 10),
                          child: Text(total.toStringAsFixed(3),
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 17
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10,),
                    Container(
                      width: 100,
                      height: 49,
                      decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border.all(
                              color: Colors.white,
                              width: 2
                          ),
                          borderRadius: BorderRadius.circular(10)
                      ),
                      child: Center(
                        child: DropdownButton<String>(
                          dropdownColor: Colors.grey.shade900,
                          value: toCurrency,
                          items: currencies.map((currency) {
                            return DropdownMenuItem<String>(
                              value: currency,
                              child: Text(currency, style: TextStyle(color: Colors.white),),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              toCurrency = value!;
                            });
                            _getRate();
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'Rate: $rate',
                style: TextStyle(
                    color: Colors.white,
                    letterSpacing: 1.4
                ),
              ),
              SizedBox(height: 20),
              InkWell(
                onTap: _convert,
                child: Container(
                  height: 50,
                  width: 170,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                          color: Colors.grey,
                          width: 2
                      ),
                      borderRadius: BorderRadius.circular(10)
                  ),
                  child: Center(
                    child: Text(
                      'CONVERT',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 17,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w500
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
