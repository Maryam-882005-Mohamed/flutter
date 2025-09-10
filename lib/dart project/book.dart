class Book{
  late String title;
  late String author;
  late String isbn;
  late bool isAvailable;
  Book({required this.title, required this.author, required this.isbn, required this.isAvailable});
  void borrowBook() {
    if (isAvailable) {
      isAvailable = false;
      print('$title by $author has been borrowed.');
    } else {
      print('Sorry, $title by $author is not available for borrowing.');
    }

  }
  void returnBook() {
    isAvailable = true;
    print('$title by $author has been returned.');
  }

}