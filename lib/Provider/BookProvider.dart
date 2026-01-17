import 'package:flutter/cupertino.dart';
import 'package:untitled2/Serviecs/BookServiecs.dart';

import '../Models/Book.dart';

class BookProvider extends ChangeNotifier
{
  Book? Model;
  Book? SearchModel;
  Future<void> getBooks() async
  {
    Model = await BookServies.getBook();
    notifyListeners();
  }
  Future<void> searchBooks({required String value}) async
  {
    SearchModel = await BookServies.search(BookName: value);
    notifyListeners();
  }
}