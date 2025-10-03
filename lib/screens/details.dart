import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/country_provider.dart';

class Details extends StatefulWidget {
  final String capital;
  final String flags;
  final String countryName;
  const Details({
    super.key,
    required this.countryName,
    required this.capital,
    required this.flags,
  });

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<CountryProvider>(
        context,
        listen: false,
      ).getDetails(widget.countryName);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Country Details", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Consumer<CountryProvider>(
        builder: (context, value, child) {
          if (value.isLoadingDetails) {
            return Center(child: CircularProgressIndicator());
          }
          final countryAll = value.countryDetails;
          return ListView(
            children: [
              Card(
                elevation: 4,
                margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Image.network(widget.flags, width: 40),
                  ),
                  title: Text(widget.countryName),
                  subtitle: Text('Capital : ${widget.capital}'),
                ),
              ),
              if (countryAll.isEmpty)
                Center(child: Text("No details"))
              else
                ...countryAll.map(
                  (country) => Card(
                    margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        spacing: 20,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            " Additional Details",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Column(
                                spacing: 10,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text("Population :"),
                                  Text("Currency :"),
                                  Text("Symbol :"),
                                  Text("Region : "),
                                  Text("Languages : "),
                                ],
                              ),
                              SizedBox(width: 60),
                              Column(
                                spacing: 10,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text((country.population ?? 0).toString()),

                                  if (country.currencies != null) ...[
                                    Text(country.currencies!.name ?? 'N/A'),
                                    Text(country.currencies!.symbol ?? 'N/A'),
                                  ],
                                  Text(country.region ?? 'N/A'),
                                  Text(country.languages!.values.join('  , ')),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

// ),
