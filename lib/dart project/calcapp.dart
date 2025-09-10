
import 'dart:io';

main(){
  print("please enter the 1st number : ");
  int num1 =int.parse(stdin.readLineSync()!);
  print("please enter the 2nd number :");
  int num2 =int.parse(stdin.readLineSync()!);
  print("The result of Addition $num1 + $num2 = ${num1+num2}");
  print("The result of Subtraction $num1 - $num2 = ${num1-num2}");
  print("The result of Multiplication $num1 * $num2 = ${num1*num2}");
  print("The result of division $num1 / $num2 = ${num1/num2}");
}