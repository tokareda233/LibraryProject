import 'package:flutter/material.dart';
import 'package:library_project/Providers/LibraryProvider.dart';
import 'package:library_project/Views/BookDetails.dart';
import 'package:library_project/Views/Search.dart';
import 'package:provider/provider.dart';

class Bookstore extends StatelessWidget {
  const Bookstore({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Book Store",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        leading: IconButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => Search(),));
        }, icon: Icon(Icons.search,color: Colors.white,)),
        backgroundColor: Color(0xff123B63),
      ),

      body: Consumer<Libraryprovider>(
        builder: (context, value, child){
        if(value.librarymodel==null){
          value.getbooksprovider();
          return Center(child: CircularProgressIndicator(),);
        }else{
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
              itemCount: value.librarymodel!.data.length,
              itemBuilder: (context, index) => GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Bookdetails(
                    author: value.librarymodel!.data[index]["author"],
                    description: value.librarymodel!.data[index]["description"],
                    imageUrl: value.librarymodel!.data[index]["imageUrl"], 
                    price: value.librarymodel!.data[index]["price"], 
                    title: value.librarymodel!.data[index]["title"]
                    ),));
                },
                child: Card(
                 elevation: 3,
                 child: ListTile(
                  title: Text(value.librarymodel!.data[index]["title"],style: TextStyle(fontWeight: FontWeight.bold),),
                  subtitle: Text("${value.librarymodel!.data[index]["price"]}\$",style: TextStyle(color: Colors.green), ),
                  leading: Image.network(value.librarymodel!.data[index]["imageUrl"]),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.star,color: Colors.amber,),
                      Text(value.librarymodel!.data[index]["rate"].toString() )
                    ],
                  ),
                 ),
                ),
              ),
            ),
          );
        }
      },),
    );
  }
}