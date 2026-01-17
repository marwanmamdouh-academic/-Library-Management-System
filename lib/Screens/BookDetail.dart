import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled2/Models/Book.dart';

class Bookdetail extends StatelessWidget {
  BookModel book;
  Bookdetail({super.key,required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Book Detail",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Expanded(
          child: Container(
            width: 600,
            height: 600,
            child: Card(
              child: Column(
                children: [
                  Image.network(book.imageUrl,
                  errorBuilder: (context, error, stackTrace) => Icon(Icons.book,size: 200,),
                    width: 200,
                    height: 200,
                  ),
                  SizedBox(height: 30,),
                  Text(book.title),
                  SizedBox(height: 30,),
                  Text("${book.price}"),
                  SizedBox(height: 50,),
                  Text(book.description)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
