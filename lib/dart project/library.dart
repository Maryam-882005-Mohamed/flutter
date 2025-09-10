import 'book.dart';
import 'librarian.dart';
import 'member.dart';

class Library{
  List<Book> books=[];
  List<Member> members=[];
  List<Librarian> librarians=[];
  void registerMember(Member member){
    members.add(member);
  }
  void showavailablebooks(){
    books.forEach((book) {
      if(book.isAvailable){
        print(book.title);
      }
    });
  }
}