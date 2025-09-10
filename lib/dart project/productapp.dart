import 'dart:io';

main(){
  double priceA = 25.50;
  double priceV = 30.25;
  double priceC = 90.00;
  double priceU = 45.75;
  print("please enter quantity of product A : ");
  int QuantityA = int.parse(stdin.readLineSync()!);
  print("please enter quantity of product V : ");
  int QuantityV = int.parse(stdin.readLineSync()!);
  print("please enter quantity of product C : ");
  int QuantityC = int.parse(stdin.readLineSync()!);
  print("please enter quantity of product U : ");
  int QuantityU = int.parse(stdin.readLineSync()!);
  print(" The total price of product A with quantity $QuantityA is ${QuantityA*priceA}");
  print(" The total price of product V with quantity $QuantityV is ${QuantityV*priceV}");
  print(" The total price of product C with quantity $QuantityC is ${QuantityC*priceC}");
  print(" The total price of product U with quantity $QuantityU is ${QuantityU*priceU}");
  print (" The total price of all products A , V , C, U is :  ${QuantityA*priceA+QuantityV*priceV+QuantityC*priceC+QuantityU*priceU}");
  print(" The total price of product A with quantity $QuantityA after discount is ${priceA-(priceA/100*1.5)}");
  print(" The total price of product V with quantity $QuantityV after discount is ${priceV-(priceV/100*0.75)}");
  print(" The total price of product C with quantity $QuantityC after discount is ${priceC-(priceC/100*1.0)}");
  print(" The total price of product U with quantity $QuantityU after discount is ${priceU-(priceU/100*1.5)}");
  print (" The total price of all products A , V , C, U after discount is : ${priceA-(priceA/100*1.5)+priceV-(priceV/100*0.75)+priceC-(priceC/100*1.0)+priceU-(priceU/100*1.5)} ");
}