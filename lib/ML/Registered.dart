import 'dart:convert';
import 'dart:ui';


String embeddingsToJson(List<double> embeddings) {
  return jsonEncode(embeddings);
  }
List<double> embeddingsFromJson(String json) {
  final List<dynamic> data = jsonDecode(json);
  return data.cast<double>();
}


class Registered {

 String knownName;
  
List<double> knownEmb;
  
  
  /// Constructs a Category.
  Registered({ required this.knownName,required this.knownEmb});


  // Deserialize from JSON


  factory Registered.fromMap(Map<String, dynamic> data) {
    return Registered(
      knownName: data['knownName'],
      knownEmb: embeddingsFromJson(data['knownEmb']),
    );
  }

  Map<String, Object?> toMap() {
    var map = <String, Object?>{
      'knownName': knownName,
      
      'knownEmb':embeddingsToJson(knownEmb),
      
    };
    return map;
  }

}



