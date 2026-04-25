import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:metapi_application_1/countryModel.dart';

class CountryDetailScreen extends StatelessWidget {
  final Countrymodel country;
  const CountryDetailScreen({Key? key, required this.country})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: const Text(
          "Country Detail Screen",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 250,
            child: SvgPicture.network(country.flag, fit: BoxFit.cover),
          ),
          const SizedBox(height: 20),
          Text(
            country.name,
            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),

          Text(
            "ISO2: ${country.iso2}",
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(
            "ISO3: ${country.iso3}",
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
