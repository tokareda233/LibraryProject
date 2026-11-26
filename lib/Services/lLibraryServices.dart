import 'package:dio/dio.dart';
import 'package:library_project/Models/Librarymodel.dart';

class Llibraryservices {

static Dio dio=Dio();
static Future<Librarymodel> getLibraryServise()async{

  try{
    Response response=await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBooks");
    return Librarymodel.fromJson(response.data);
  }catch(e){
    throw Exception(e);
  }

}
static Future<Librarymodel> SearchBookService(String title)async{
try{
    Response response=await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?Bookname=$title");
    return Librarymodel.fromJson(response.data);
  }catch(e){
    throw Exception(e);
  }
}

}