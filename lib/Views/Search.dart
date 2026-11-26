import 'package:flutter/material.dart';
import 'package:library_project/Providers/LibraryProvider.dart';
import 'package:library_project/Views/BookDetails.dart';
import 'package:provider/provider.dart';

class Search extends StatelessWidget {
  TextEditingController textcontroller=TextEditingController();
   Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search Book",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Color(0xff123B63),
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 5,),
            TextField(
              onChanged: (val) {
                
                Provider.of<Libraryprovider>(context, listen: false).SearchBookProvider(val.trim());
              },
               controller: textcontroller,
               decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hint: Text("search....."),
                enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: const BorderSide(
                color: Colors.transparent,
           
                 ),),

                 focusedBorder: OutlineInputBorder(
                 borderRadius: BorderRadius.circular(25),
                 borderSide: const BorderSide(
                 color: Colors.transparent,
        
                 ),),
                 filled: true,
                 fillColor: const Color.fromARGB(255, 165, 164, 165).withValues(alpha: 0.2),
              ),
            ),
            SizedBox(height: 10,),
            Expanded(
              child: Consumer<Libraryprovider>(
                builder: (context, value, child) {
                  if(value.Search==null){
                    return Center(child: Text("Searching....."),);
                  }else{
                    return ListView.builder(
                    itemCount: value.Search!.data.length,
                    itemBuilder: (context, index) => GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Bookdetails(
                          author: value.Search!.data[index]["author"],
                          description: value.Search!.data[index]["description"],
                          imageUrl: value.Search!.data[index]["imageUrl"], 
                          price: value.Search!.data[index]["price"], 
                          title: value.Search!.data[index]["title"]
                      ),
                      ));
                      },
                      child: Card(
                        elevation: 3,
                        child: ListTile(
                        title: Text(value.Search!.data[index]["title"],style: TextStyle(fontWeight: FontWeight.bold),),
                        subtitle: Text("${value.Search!.data[index]["price"]}\$",style: TextStyle(color: Colors.green), ),
                        leading: Image.network(value.Search!.data[index]["imageUrl"]),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.star,color: Colors.amber,),
                            Text(value.Search!.data[index]["rate"].toString() )
                          ],
                        ),
                                      
                                          ),
                      ),
                    ),);
                  }
                }),
            )
          ],
        ),
      ),
    );
  }
}