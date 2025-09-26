import 'package:covid_detection/Models/world_states_model.dart';
import 'package:covid_detection/Services/states_services.dart';
import 'package:covid_detection/view/countries_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
class WorldStatesScreen extends StatefulWidget {
  const WorldStatesScreen({super.key});

  @override
  State<WorldStatesScreen> createState() => _WorldStatesScreenState();
}

class _WorldStatesScreenState extends State<WorldStatesScreen> with TickerProviderStateMixin{
  StatesServices statesServices=StatesServices();
   late final AnimationController _controller = AnimationController(
    duration: Duration(seconds: 3),
    vsync: this,
  )..repeat();
  @override
  @override
void dispose() {
  _controller.dispose(); // dispose controller first
  super.dispose();       // then call parent dispose
}
final colorList= <Color> [
  Color(0xff42B5F4),
  Color(0xff1aa260),
  Color(0xffde5246),
];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child:Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              FutureBuilder(
                future:statesServices.fetchWorldStatesRecord() ,
                 builder: (context,AsyncSnapshot<WorldStatesModel> snapshot){
                  if(!snapshot.hasData){
                    return Expanded(
                      flex: 1,
                      child: SpinKitFadingCircle(
                       color: Colors.white,
                       size: 50,
                       controller: _controller,
                      ));
                  }
                  else {
                     return Column(
                    children: [
                   PieChart(
                chartType: ChartType.ring,
                legendOptions: LegendOptions(
                  legendPosition: LegendPosition.left
                ),
                colorList: colorList,
                chartRadius: MediaQuery.of(context).size.width /3.2,
                animationDuration: Duration(milliseconds: 1200),
                chartValuesOptions: ChartValuesOptions(
                  showChartValuesInPercentage: true
                ),
                dataMap: {
                  "Total": double.parse(snapshot.data!.cases.toString()),
                  "Recovered":double.parse(snapshot.data!.recovered.toString()),
                  "Deaths":double.parse(snapshot.data!.deaths.toString())
          
                },
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.08),
                Card(
                  child: Column(
                    children: [
                     ReusableRow(title: "Total Cases", value: snapshot.data!.cases.toString()),
                     ReusableRow(title: "Deaths", value: snapshot.data!.deaths.toString()),
                     ReusableRow(title: "Recovered", value: snapshot.data!.recovered.toString()),
                     ReusableRow(title: "Active", value: snapshot.data!.active.toString()),
                     ReusableRow(title: "Critical", value: snapshot.data!.critical.toString()),
                     ReusableRow(title: "Tests", value: snapshot.data!.tests.toString()),
                    ],
                  )
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.08),
                GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> CountriesListScreen()));
                  },
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color(0xff42B5F4),
                    ),
                    child: Center(child: Text('Track Countries')),
                  ),
                )
                    ],
                  );
                  }
                 
                 }),  
            ],
          ),
        ) 
      ),
      
    );
  }
}
// ignore: must_be_immutable
class ReusableRow extends StatelessWidget {
  String title,value;
   ReusableRow({super.key,required this.title,required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0,right: 10,top: 10,bottom: 5),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title),
              Text(value)
            ],
          ),
          SizedBox(height: 5,),
          Divider(),
        ],
      ),
    );
  }
}