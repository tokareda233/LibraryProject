import 'package:flutter/material.dart';

class Bookdetails extends StatelessWidget {
  String title;
  String description;
  String author;
  String imageUrl;
  num price;
   Bookdetails({super.key,required this.author,required this.description,required this.imageUrl,required this.price ,required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

        appBar: AppBar(
        title: Text("Book Details",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Color(0xff123B63),
       ),

      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SizedBox(
          height: 450,
          width: double.infinity,
          child: Card(
            elevation: 3,
            
            child:Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  SizedBox(height: 20,),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12)
                    ),
                    height: 180,
                    width: 150,
                    child: Image.network(imageUrl,fit: BoxFit.cover,),
                    clipBehavior:Clip.antiAlias,
                  ),
                  SizedBox(height: 10,),
                  Text(title,style: TextStyle(fontWeight: FontWeight.bold),),
                  SizedBox(height: 10,),
                  Text(author),
                  SizedBox(height: 10,),
                  Text("${price}\$",style: TextStyle(color: Colors.green),),
                  SizedBox(height: 10,), 
                  Text(description)
                ],
              ),
            )
          ),
        ),
      ),

    );
  }
}