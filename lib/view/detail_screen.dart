import 'package:covid_detection/view/world_states.dart';
import 'package:flutter/material.dart';

class DetailScreen extends StatefulWidget {
  String country,flag,cases,deaths,recovered,active,tests,continent;
  DetailScreen(this.country,this.flag,this.cases,this.deaths,this.recovered,this.active,this.tests,this.continent,);

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: (){
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios)),
        title: Text(widget.country),
        centerTitle: true,

      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.topCenter,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: MediaQuery.of(context).size.height *0.067),
                  child: Card(
                    child: Column(
                      children: [
                        SizedBox(height: MediaQuery.of(context).size.height *0.06,),
                        ReusableRow(title: 'Continent', value: widget.continent),
                        ReusableRow(title: 'Total Cases', value: widget.cases),
                        ReusableRow(title: 'Active Cases', value: widget.active),
                        ReusableRow(title: 'Total Deaths', value: widget.deaths),
                        ReusableRow(title: 'Total Tests', value: widget.tests),
                        ReusableRow(title: 'Total Recovered', value: widget.recovered)
                      ],
                    ),
                  ),
                ),
                CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(widget.flag),
                )
              ],
            )
          ],
        )
      ),
    );
  }
}