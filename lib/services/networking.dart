import 'package:http/http.dart';
import 'dart:convert';

class Networking {
  Future getData(String url) async {
    // print(1);
    var response = await get(url);
    // print(response.statusCode);
    var data = json.decode(response.body);
    return data;
  }

  Future deleteData(String url) async {
    // print(1);
    var response = await get(url);
    // print(response.statusCode);
    //var data = json.decode(response.body);
    return response.body;
  }

  Future postData(String url, Map map) async {
    var response = await post(
      url,
      body: json.encode(map),
      headers: {'Content-Type': 'application/json'},
    );
    return response.statusCode;
  }
}
