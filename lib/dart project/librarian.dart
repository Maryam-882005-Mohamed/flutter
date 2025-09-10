import 'book.dart';
import 'library.dart';

class Librarian {
  late String name;
  late int employeeId;
  late Library library;

  Librarian({
    required this.name,
    required this.employeeId,
    required this.library,
  });


  void addBook(Book book) {
    library.books.add(book);
  }

  void removeBook(Book book) {
    library.books.remove(book);
  }
}
