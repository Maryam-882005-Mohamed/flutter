import 'dart:io';

main(){
  print ("please enter the 1st number : ");
  int num1 = int.parse(stdin.readLineSync()!);
  print("please enter the 2nd number : ");
  int num2 = int.parse(stdin.readLineSync()!);
  print("please choose the operator ( + , - , * , / , % ) ");
  String ch =stdin.readLineSync()!;
  if(ch=="+")
    print(" The result of addition $num1 + $num2 is ${num1+num2}");
  else if (ch==" -")
    print(" The result of subtraction $num1 - $num2 is ${num1-num2}");
  else if (ch=="*")
    print(" The result of multiplication $num1 * $num2 is ${num1*num2}");
  else if (ch=="/")
    print(" The result of division $num1 / $num2 is ${num1/num2}");
  else
    print(" The result of modulus  $num1 % $num2 is ${num1%num2}");
}