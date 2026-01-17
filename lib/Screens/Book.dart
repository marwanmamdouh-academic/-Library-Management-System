import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled2/Provider/BookProvider.dart';
import 'package:untitled2/Screens/BookDetail.dart';
import 'package:untitled2/Screens/search.dart';

class BookPage extends StatelessWidget {
  const BookPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions:[
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => Search(),));
          }, icon: Icon(Icons.search))
        ],
        title: Text("Home Page",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Consumer<BookProvider>(
        builder: (context, value, child){
          var books = value.Model?.books;
          if(value.Model == null)
          {
              value.getBooks();
              return CircularProgressIndicator();
          }
          else
          {
              return ListView.builder(itemCount: books!.length,itemBuilder: (context, i) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                      child: ListTile(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => Bookdetail(book: books[i]),));
                        },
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
                },);
          }
        },
      ),
    );
  }
}
