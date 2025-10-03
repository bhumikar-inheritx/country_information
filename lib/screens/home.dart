import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/country_provider.dart';
import 'details.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late final TextEditingController controller;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<CountryProvider>(context, listen: false).getCountry();
    });
    controller = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CountryProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Country List", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                ),
                hintText: "Search Country here",
                prefixIcon: Icon(Icons.search),
                suffixIcon: controller.text.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          controller.clear();
                          provider.searchCountry('');
                          setState(() {});
                        },
                        icon: Icon(Icons.clear),
                      )
                    : null,

                filled: true,
              ),
              onChanged: (value) {
                provider.searchCountry(value);
              },
            ),
          ),
          Expanded(
            child: Consumer<CountryProvider>(
              builder: (context, value, child) {
                if (value.isLoading) {
                  return Center(child: CircularProgressIndicator());
                }
                final countries = value.countryList;
                return ListView.builder(
                  itemCount: countries.length,
                  itemBuilder: (context, index) {
                    final country = countries[index];
                    return Card(
                      margin: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                      elevation: 3,

                      child: Column(
                        children: [
                          ListTile(
                            leading: Image.network(
                              country.flags!.png!,
                              width: 40,
                            ),
                            title: Text(country.name!.common!),
                            subtitle: Text(
                              country.capital != null &&
                                      country.capital!.isNotEmpty
                                  ? "Capital: ${country.capital!.first}"
                                  : "Capital: N/A",
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Details(
                                    countryName: country.name!.common!,
                                    capital: country.capital!.first,
                                    flags: country.flags!.png!,
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
