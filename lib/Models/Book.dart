class Book
{
    List<BookModel> books;
    Book({required this.books});
    factory Book.fromJson(List json)
    {
      List<BookModel> temp = json.map<BookModel>(
          (b)
          {
                return BookModel(id: b["id"], imageUrl: b["imageUrl"], price: b["price"], title: b["title"], author: b["author"], description: b["description"], rate: b["rate"]);
          }
      ).toList();
      return Book(books: temp);
    }
}
class BookModel
{
  final int id;
  final String imageUrl;
  final num price;
  final String title;
  final String author;
  final String description;
  final num rate;

  BookModel({required this.id, required this.imageUrl, required this.price, required this.title, required this.author, required this.description, required this.rate});
}