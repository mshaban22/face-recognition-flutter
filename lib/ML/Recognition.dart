import 'dart:convert';
import 'dart:ui';


class Recognition {
 String name;
  Rect location;
  List<double> embeddings;
  double distance;
  
  /// Constructs a Category.
  Recognition({ required this.name,required this.location,required this.embeddings,required this.distance});


}
