import 'package:dio/dio.dart';

import '../Models/Book.dart';

class BookServies
{
  static Dio dio = Dio();
  static Future<Book> getBook()async
  {
    Response response =await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBooks");
    return Book.fromJson(response.data);
  }
  static Future<Book> search({required String BookName}) async
  {
    Response response;
    if(BookName.isEmpty)
      {
        response=await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?BookName=/""");
      }
    else
      {
         response =await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?BookName=$BookName");

      }
    return Book.fromJson(response.data);
  }
}