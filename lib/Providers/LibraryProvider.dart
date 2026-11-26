import 'package:flutter/material.dart';
import 'package:library_project/Models/Librarymodel.dart';
import 'package:library_project/Services/lLibraryServices.dart';

class Libraryprovider extends ChangeNotifier {

Librarymodel? librarymodel;
Librarymodel? Search;

getbooksprovider()async{
 librarymodel= await Llibraryservices.getLibraryServise();
 notifyListeners();
}

SearchBookProvider(String title)async{
  Search=await Llibraryservices.SearchBookService(title);
  notifyListeners();
}



}