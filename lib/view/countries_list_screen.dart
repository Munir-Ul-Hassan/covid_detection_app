import 'package:covid_detection/Services/states_services.dart';
import 'package:covid_detection/view/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CountriesListScreen extends StatefulWidget {
  const CountriesListScreen({super.key});

  @override
  State<CountriesListScreen> createState() => _CountriesListScreenState();
}

class _CountriesListScreenState extends State<CountriesListScreen> {
  TextEditingController searchcontroller = TextEditingController();
  StatesServices countryLists = StatesServices();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios),
        ),
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                onChanged: (value) {
                  setState(() {});
                },
                controller: searchcontroller,
                decoration: InputDecoration(
                  hintText: 'Search with country name..',
                  contentPadding: EdgeInsets.symmetric(horizontal: 20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
              ),
            ),
            Expanded(
              child: FutureBuilder(
                future: countryLists.fetchWorldCountriesList(),
                builder: (context, AsyncSnapshot<List<dynamic>> snapshot) {
                  if (!snapshot.hasData) {
                    return ListView.builder(
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        return Shimmer.fromColors(
                          baseColor: Colors.grey.shade700,
                          highlightColor: Colors.grey.shade100,
                          child: Column(
                            children: [
                              ListTile(
                                title: Container(
                                  height: 10,
                                  width: 89,
                                  color: Colors.white,
                                ),
                                subtitle: Container(
                                  height: 10,
                                  width: 89,
                                  color: Colors.white,
                                ),
                                leading: Container(
                                  height: 50,
                                  width: 50,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  } else {
                    return ListView.builder(
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        String name = snapshot.data![index]['country']
                            .toString();
                        if (searchcontroller.text.isEmpty) {
                          return Column(
                            children: [
                              ListTile(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => DetailScreen(
                                        snapshot.data![index]['country']
                                            .toString(),
                                        snapshot
                                            .data![index]['countryInfo']['flag']
                                            .toString(),
                                        snapshot.data![index]['cases']
                                            .toString(),
                                        snapshot.data![index]['deaths']
                                            .toString(),
                                        snapshot.data![index]['recovered']
                                            .toString(),
                                        snapshot.data![index]['active']
                                            .toString(),
                                        snapshot.data![index]['tests']
                                            .toString(),
                                        snapshot.data![index]['continent']
                                            .toString(),
                                      ),
                                    ),
                                  );
                                },
                                title: Text(snapshot.data![index]['country']),
                                subtitle: Text(
                                  snapshot.data![index]['cases'].toString(),
                                ),
                                leading: Image(
                                  height: 50,
                                  width: 50,
                                  image: NetworkImage(
                                    snapshot
                                        .data![index]['countryInfo']['flag'],
                                  ),
                                ),
                              ),
                            ],
                          );
                        } else if (name.toLowerCase().contains(
                          searchcontroller.text.toLowerCase(),
                        )) {
                          return Column(
                            children: [
                              ListTile(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => DetailScreen(
                                        snapshot.data![index]['country']
                                            .toString(),
                                        snapshot
                                            .data![index]['countryInfo']['flag']
                                            .toString(),
                                        snapshot.data![index]['cases']
                                            .toString(),
                                        snapshot.data![index]['deaths']
                                            .toString(),
                                        snapshot.data![index]['recovered']
                                            .toString(),
                                        snapshot.data![index]['active']
                                            .toString(),
                                        snapshot.data![index]['tests']
                                            .toString(),
                                        snapshot.data![index]['continent']
                                            .toString(),
                                      ),
                                    ),
                                  );
                                },
                                title: Text(snapshot.data![index]['country']),
                                subtitle: Text(
                                  snapshot.data![index]['cases'].toString(),
                                ),
                                leading: Image(
                                  height: 50,
                                  width: 50,
                                  image: NetworkImage(
                                    snapshot
                                        .data![index]['countryInfo']['flag'],
                                  ),
                                ),
                              ),
                            ],
                          );
                        } else {
                          return Container();
                        }
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
