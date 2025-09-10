import 'dart:io';

main() {
  Map<String, dynamic> mymap = {};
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
          print("please enter ${i + 1} key : ");
          String key = stdin.readLineSync()!;
          print("please enter ${i + 1} value : ");
          dynamic value = stdin.readLineSync()!;
          mymap[key] = value;
        }
        print("All elements added in map successfully ");
        break;
      case 2:
        print("please enter if you want to remove by ( key / value )");
        String ans = stdin.readLineSync()!;
        switch (ans) {
          case "key":
            print("please enter the key of value ");
            String key = stdin.readLineSync()!;
            if (mymap.containsKey(key)) {
              mymap.remove(key);
              print("Removed successfully ");
            } else {
              print("Key not found");
            }
          case "value":
            print("Enter value: ");
            String val = stdin.readLineSync()!;
            String key = "";
            mymap.forEach((k, v) {
              if (v == val) {
                key = k;
              }
            });
            if (key != "") {
              mymap.remove(key);
              print("Removed");
            } else {
              print("Not found");
            }
            break;
        }
      case 3:
        print("please enter the old value to update  ");
        dynamic val=stdin.readLineSync();
        if(mymap.containsValue(val)){
          mymap.forEach((key,value){
            if(value==val){
              print("please enter the new value to update  ");
              dynamic value=stdin.readLineSync();
              mymap[key]=value;
            }
          });
        }

      case 4:
        print("Elements of map :");
        mymap.forEach((key,val){
          print("$key $val");
        });
      case 5:
        print("please write if you want to search by (found_not found / get key ");
        String choice=stdin.readLineSync()!;
        switch(choice){
          case "found_not found":
            print("please enter the value  ");
            String val =stdin.readLineSync()!;
            if(mymap.containsValue(val)){
              print("The value found $val in map ");
            }else{
              print(" The value $val not found ");
            }
          case"get key":
            print("please enter the value  ");
            dynamic value=stdin.readLineSync()!;
            String? keyfound;
            if (mymap.containsValue(value)){
              mymap.forEach((key,val){
                if(val==value){
                  keyfound=key;
                  print(" The value $value found at index $keyfound");
                }else{
                  print("The value $value not found in the map please enter valid value ");
                }
              });
            }
        }
      default:
        print("Invalid choice, please select between 1 and 5");
    }
    print("Do you want to make another choice ? (yes/no)");
    ch = stdin.readLineSync();
  } while (ch == "yes");
}

