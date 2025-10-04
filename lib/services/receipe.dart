import 'dart:convert';
import 'package:recipe_app/models/hits.dart';
import 'package:http/http.dart' as http;

class Recipie {
  List<Hits> hits = [];
  

  Future<void> getReceipe() async {                                
  var textEditingController;
  var url =Uri.parse("https://api.edamam.com/search?q=${textEditingController.text}&app_id=4944b81c&app_key=ec9355a3498a3b302a0803a824079667");
    var response = await http.get(url);

    var jsonData = jsonDecode(response.body);
    jsonData["hits"].forEach((element) {
      // ignore: unused_local_variable
      Hits hits = Hits(
        recipeModel: element['recipe'],
      );
      // hits.recipeModel = add(Hits.fromMap(hits.recipeModel));
      
    });
  }
}
