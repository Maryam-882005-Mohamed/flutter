import 'dart:io';

main() {
  List<int> mylist = [];
  String? ch;
  do {
    print("please choose number from ( 1---> 5 )");
    print("1) Add value ");
    print("2) Remove value ");
    print("3) Update value ");
    print("4) Show value ");
    print("5) Search value ");
    int choice = int.parse(stdin.readLineSync()!);
    switch (choice) {
      case 1:
        print("please number of elements you want to add ");
        int num = int.parse(stdin.readLineSync()!);
        for (int i = 0; i < num; i++) {
          print("please enter ${i + 1} element : ");
          int val = int.parse(stdin.readLineSync()!);
          mylist.add(val);
        }
        print("All elements added in list successfully ");
      case 2:
        print("please write if you want to remove by (value / index )");
        String choice = stdin.readLineSync()!;
        switch (choice) {
          case "value":
            print("please enter the value that you want to remove");
            int val = int.parse(stdin.readLineSync()!);
            if (mylist.contains(val)) {
              mylist.remove(val);
              print("Removed successfully ");
            } else {
              print("Value not found please another one ");
            }
          case "index":
            print("please enter the index that you want to remove");
            int index = int.parse(stdin.readLineSync()!);
            if (index >= 0 && index < mylist.length) {
              mylist.removeAt(index);
              print("Removed successfully ");
            } else {
              print("Index not found please another one ");
            }
        }
      case 3:
        print("please enter the old value that you want to update ");
        int val = int.parse(stdin.readLineSync()!);
        if (mylist.contains(val)) {
          print("please enter the new value ");
          int newvalue = int.parse(stdin.readLineSync()!);
          int index = mylist.indexOf(val);
          mylist[index] = newvalue;
          print("Value updated successfully ");
        } else {
          print("Value not found please another one ");
        }
      case 4:
        print("Elements of the list : ");
        mylist.forEach((element) {
          print("$element");
        });
      case 5:
        print("please write if you want to search by (found_not found / get index )");
        String search = stdin.readLineSync()!;
        switch (search) {
          case "found_not found":
            print("please enter the value that you want to search on ");
            int val = int.parse(stdin.readLineSync()!);
            if (mylist.contains(val)) {
              print("The value $val found in list ");
            } else {
              print("The value $val not found in list");
            }
          case "get index":
            print("please enter the value that you want to search on ");
            int val = int.parse(stdin.readLineSync()!);
            int index = mylist.indexOf(val);
            if (mylist.contains(val)) {
              print("The value $val found at index $index");
            } else {
              print("The value $val not found at index $index please enter valid value ");
            }
        }
      default:
        print("Invalid choice, please select between 1 and 5");
    }

    print("Do you want to make another choice (yes/no) ");
    ch = stdin.readLineSync()!;
  } while (ch.toLowerCase() == "yes");
}
