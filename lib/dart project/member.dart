import 'book.dart';

class Member{
  late String name;
  late int id;
  List<Book> books=[];
  void borrowBook(Book book){
    books.add(book);
    book.borrowBook();
  }
  void returnBook(Book book){
    books.remove(book);
    book.returnBook();

  }

}