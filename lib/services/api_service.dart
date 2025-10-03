import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import '../core/constants/api_constants.dart';
import '../models/country.dart';
import '../models/country_detail.dart';

class CountryService {
  Future<List<Country>> fetchCountry() async {
    try {
      final response = await http.get(Uri.parse(AppConstants.country));
      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Country.fromJson(json)).toList();
      } else {
        return throw Exception("Failed to load");
      }
    } catch (e) {
      debugPrint("Exception $e");
    }
    throw "Fail to Fetch";
  }

  Future<List<CountryDetail>> getAll(String countryName) async {
    try {
      final res = await http.get(
        Uri.parse(
          "https://restcountries.com/v3"
          ".1/name/$countryName",
        ),
      );
      if (res.statusCode == 200) {
        List<dynamic> list = jsonDecode(res.body);
        return list.map((json) => CountryDetail.fromJson(json)).toList();
      }
    } catch (e) {
      debugPrint("Exception : $e");
    }
    throw " Failed to Fetch All details";
  }
}
