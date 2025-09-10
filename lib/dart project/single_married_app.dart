import 'dart:io';
main(){
  print("please enter if you married or single :");
  String stat = stdin.readLineSync()!;
  if (stat=="married"){
    print ("please enter number of children : ");
    int num=int.parse(stdin.readLineSync()!);
    if (num>=0 && num<=3){
      print(" The total salary is : ${1200+num*150}");
    }
    else if (num>=4 && num<=6){
      print(" The total salary is : ${1800+num*250}");
    }
    else if (num>=7){
      print(" The total salary is : ${2000+num*300}");
    }
  }
  else if(stat=="single"){
    print ("please enter number of experience years  : ");
    int years=int.parse(stdin.readLineSync()!);
    if(years >=0 && years <=5){
      print(" The total salary is : ${1000+years*200}");
    }
    else if (years >= 6 && years <=10){
      print(" The total salary is : ${1500+years*400}");
    }
    else if (years >=11){
      print(" The total salary is : ${2000+years*600}");
    }
  }
   else
     print("please enter valid input ( married or single ) ");
}