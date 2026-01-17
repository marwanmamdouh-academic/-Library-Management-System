import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled2/Models/Book.dart';
import 'package:untitled2/Provider/BookProvider.dart';

class Search extends StatelessWidget {
  TextEditingController text = TextEditingController();
  GlobalKey<FormState> glkey = GlobalKey();
   Search({super.key});

  @override
  Widget build(BuildContext context) {
    BookProvider bookProvider = Provider.of(context,listen: false);
    return Scaffold(
      appBar: AppBar(

        title: Text("search",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          SizedBox(height: 20,),
          TextFormField(
              decoration: InputDecoration(
                labelText: "search",
                border: OutlineInputBorder()
              ),
              controller: text,
            onChanged:(value) {

                    bookProvider.searchBooks(value: text.text);

            },
            ),

          SizedBox(height: 20,),
          Consumer<BookProvider>(builder: (context, value, child) {
            var books = value.SearchModel?.books;
             if(text.text == "")
              {
                return Container(
                  child: Text("Search Page"),
                );
              }
            if (books == null || books.isEmpty) {
              return Center(child: Text("No Item Found"));
            }
            else
              {
                return Expanded(
                  child: ListView.builder(itemCount: books!.length,itemBuilder: (context, i) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Card(
                        child: ListTile(

                          leading: Image.network(books[i].imageUrl,
                            errorBuilder: (context, error, stackTrace) => Icon(Icons.book),
                          ),
                          title: Text(books[i].title),
                          subtitle: Text("${books[i].price}"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.star,color: Colors.yellow,),
                              SizedBox(width: 5,),
                              Text("${books[i].rate}")
                            ],
                          ),
                        ),
                      ),
                    );
                  },),
                );
              }
          },)

        ],
      )
    );
  }
}
