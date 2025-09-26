import 'dart:convert';

import 'package:covid_detection/Models/world_states_model.dart';
import 'package:covid_detection/Services/Utilities/app_url.dart';
import 'package:http/http.dart' as http;

class StatesServices {

  Future<WorldStatesModel> fetchWorldStatesRecord () async  {
    final response =await http.get(Uri.parse(AppUrl.worldStateApi));
    if(response.statusCode == 200){
      var data=jsonDecode(response.body);
      return WorldStatesModel.fromJson(data);


    }else{
      throw Exception('Error in fetching');
    }

  }

    Future<List<dynamic>> fetchWorldCountriesList () async  {
    final response =await http.get(Uri.parse(AppUrl.countriesList));
    var data;
    if(response.statusCode == 200){
       data=jsonDecode(response.body);
        return data;
       

    }else{
      throw Exception('Error in fetching');
    }

  }
}
