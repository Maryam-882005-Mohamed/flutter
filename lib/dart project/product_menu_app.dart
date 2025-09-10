import 'dart:io';

void main() {
  double priceA = 25.50;
  double priceV = 30.25;
  double priceC = 90.00;
  double priceU = 45.75;
  int qA = 0, qV = 0, qC = 0, qU = 0;
  String ch;
  do {
    print("please choose number from (1 ---> 4 )");
    print("---------------Menu-------------");
    print("1) product A with price $priceA ");
    print("2) product V with price $priceV ");
    print("3) product C with price $priceC ");
    print("4) product U with price $priceU ");
    int num = int.parse(stdin.readLineSync()!);
    switch (num) {
      case 1:
        print("please enter the quantity of product A :");
        qA = int.parse(stdin.readLineSync()!);
        break;
      case 2:
        print("please enter the quantity of product V :");
        qV = int.parse(stdin.readLineSync()!);
        break;
      case 3:
        print("please enter the quantity of product C :");
        qC = int.parse(stdin.readLineSync()!);
        break;
      case 4:
        print("please enter the quantity of product U :");
        qU = int.parse(stdin.readLineSync()!);
        break;
      default:
        print("please enter valid number from 1 --- > 4");
    }
    print("Do you want to make another order ( yes / no )");
    ch = stdin.readLineSync()!;
  } while (ch.toLowerCase() == "yes");

  double totalA = priceA * qA;
  double totalV = priceV * qV;
  double totalC = priceC * qC;
  double totalU = priceU * qU;
  double total = totalA + totalV + totalC + totalU;

  print("---------------------Invoice-------------------");
  print(" productName----- Price --------Quantity------- Total  ");
  if (qA > 0) {
    print(" ProductA         $priceA               $qA          $totalA    ");
  }
  if (qV > 0) {
    print(" ProductV         $priceV               $qV          $totalV    ");
  }
  if (qC > 0) {
    print(" ProductC         $priceC               $qC          $totalC    ");
  }
  if (qU > 0) {
    print(" ProductU         $priceU                $qU         $totalU    ");
  }
  print(" The total of all products is :  $total    ");
}