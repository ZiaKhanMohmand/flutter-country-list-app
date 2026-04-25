import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:metapi_application_1/countryDetailScreen.dart';
import 'package:metapi_application_1/countryModel.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_svg/flutter_svg.dart';

class Countrylistscreen extends StatefulWidget {
  const Countrylistscreen({Key? key}) : super(key: key);

  @override
  _CountrylistscreenState createState() => _CountrylistscreenState();
}

class _CountrylistscreenState extends State<Countrylistscreen> {
  Future<List<Countrymodel>> getAllCountries() async {
    const url = 'https://countriesnow.space/api/v0.1/countries/flag/images';

    var response = await http.get(Uri.parse(url));

    var jsonData = jsonDecode(response.body);
    var jsonArray = jsonData['data'];

    List<Countrymodel> countries = [];
    for (var jsonCountry in jsonArray) {
      Countrymodel country = Countrymodel(
        name: jsonCountry['name'],
        flag: jsonCountry['flag'],
        iso2: jsonCountry['iso2'],
        iso3: jsonCountry['iso3'],
      );
      countries.add(country);
    }
    return countries;
  }

  // Process the response and return the list of countries

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: const Text(
          "Country List Screen",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Countrymodel>>(
        future: getAllCountries(),
        builder: (context, snapshot) {
          if (snapshot.data == null) {
            return const Center(child: CircularProgressIndicator());
          } else {
            List<Countrymodel> countries = snapshot.data!;

            return Padding(
              padding: const EdgeInsets.all(10),
              child: ListView.builder(
                itemCount: countries.length,
                itemBuilder: (context, index) {
                  Countrymodel country = countries[index];

                  return InkWell(
                    onTap: () {
                      // Handle coun
                      //
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return CountryDetailScreen(country: country);
                          },
                        ),
                      );
                      //
                      //try tap event
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 15, right: 15),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        margin: EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: Colors.grey[800],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 80,
                              height: 60,
                              child: SvgPicture.network(
                                country.flag,
                                width: 50,
                                height: 30,
                                fit: BoxFit.contain,
                              ),
                            ),
                            const SizedBox(width: 20),

                            Expanded(
                              child: Text(
                                country.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 5),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: Colors.white,
                                ),

                                child: Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.black,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          }
        },
      ),
    );
  }
}
