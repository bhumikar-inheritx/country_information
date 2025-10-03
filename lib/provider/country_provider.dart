import 'package:country_information_app/models/country_detail.dart';
import 'package:country_information_app/services/api_service.dart';
import 'package:flutter/cupertino.dart';

import '../models/country.dart';

class CountryProvider extends ChangeNotifier {
  final CountryService _service = CountryService();
  bool isLoading = false;
  bool isLoadingDetails = false;

  List<Country> _countryList = [];
  List<CountryDetail> _countryDetails = [];
  List<Country> _filteredList = [];

  List<Country> get countryList => _filteredList;

  List<CountryDetail> get countryDetails => _countryDetails;

  Future<void> getCountry() async {
    isLoading = true;
    notifyListeners();

    final response = await _service.fetchCountry();
    _countryList = response;
    _filteredList = response;
    isLoading = false;
    notifyListeners();
  }

  Future<void> getDetails(String countryName) async {
    isLoadingDetails = true;
    notifyListeners();

    _countryDetails = await _service.getAll(countryName);
    // _countryDetails = await res;
    isLoadingDetails = false;
    notifyListeners();
  }

  void searchCountry(String query) {
    if (query.isEmpty) {
      _filteredList = _countryList;
    } else {
      _filteredList = _countryList
          .where(
            (country) => country.name!.common!.toLowerCase().contains(
              query.toLowerCase(),
            ),
          )
          .toList();
    }
    notifyListeners();
  }
}
