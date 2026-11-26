class Librarymodel {

  List<dynamic> data;

  Librarymodel({required this.data});
  
  factory Librarymodel.fromJson(List<dynamic> json){
    return Librarymodel(data: json);
  }
}