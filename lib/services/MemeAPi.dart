import 'dart:convert';

import '../Model/MemeModel.dart';
import 'package:http/http.dart' as http;

class MemeApi{
  static Future<MemeModel> fetchMeme() async {
    final response = await http.get(Uri.parse('https://meme-api.com/gimme'));
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body.toString());
      return MemeModel.fromJson(data);
    } else {
      throw Exception('Failed to load meme');
    }
  }
}