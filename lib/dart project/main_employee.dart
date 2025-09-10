import 'dart:io';

import 'package:flutter/material.dart';
import 'package:untitled/dart%20project/ShopingCart.dart';
import 'package:untitled/dart%20project/product.dart';
import 'package:untitled/dart%20project/shopweb.dart';

main() {
  ShopWebSite firstShop = ShopWebSite();
  ShopingCart cart = ShopingCart();
  String ch;
  do {
    print(
      'Are u admin or user ?\n'
          '1- Admin\n'
          '2- User',
    );
    int choice = int.parse(stdin.readLineSync()!);
    switch (choice) {
      case 1:
        print(
          'Choose an operation :\n'
              '1-Add new visitor.\n'
              '2-Add product.\n'
              '3-Remove product by name.\n'
              '4-Search product by name.\n'
              '5-Search product by price\n',
        );
        int innerChoice = int.parse(stdin.readLineSync()!);
        switch (innerChoice) {
          case 1:
            stdout.write('Enter the visitor name: ');
            String vName = stdin.readLineSync()!;
            stdout.write('Enter the visitor Email: ');
            String vEmail = stdin.readLineSync()!;
            firstShop.addVisitor(vName, vEmail);
            break;
          case 2:
            stdout.write('Enter the product name: ');
            String pName = stdin.readLineSync()!;
            stdout.write('Enter the product description: ');
            String pDescription = stdin.readLineSync()!;
            stdout.write('Enter the product price: ');
            double pPrice = double.parse(stdin.readLineSync()!);
            stdout.write('Enter the product discount: ');
            double pDiscount = double.parse(stdin.readLineSync()!);
            stdout.write('Enter the product quantity: ');
            int pQuantity = int.parse(stdin.readLineSync()!);
            Product product1 = Product(
              name: pName,
              description: pDescription,
              price: pPrice,
              discount: pDiscount,
              quantity: pQuantity,
            );
            firstShop.addProduct(product1);
            break;
          case 3:
            stdout.write('Enter the product name: ');
            String pName = stdin.readLineSync()!;
            firstShop.removeProduct(pName);
            break;
          case 4:
            stdout.write('Enter a product name to search: ');
            String pName = stdin.readLineSync()!;
            int? index = firstShop.searchProductByName(pName);
            if (index != null) {
              print("Product found at index $index");
            } else {
              print("Product not found");
            }
            break;
          case 5:
            stdout.write('Enter a product price to search: ');
            double pPrice = double.parse(stdin.readLineSync()!);
            int? index = firstShop.searchProductByPrice(pPrice);
            if (index != null) {
              print("Product found at index $index");
            } else {
              print("Product not found");
            }
            break;
          case 0:
            exit(0);
          default:
            print('Invalid choice');
        }
        break;

      case 2:
        print('Enter your name to login: ');
        String name = stdin.readLineSync()!;
        bool found = false;
        firstShop.visitors.forEach((v) {
          if (v.name == name) {
            print('Welcome $name');
            found = true;
          }
        });
        if (found) {
          print(
            'Choose an operation :\n'
                '1-Add product to cart.\n'
                '2-Remove product from cart.\n'
                '3-Total price.\n'
                '4-Total after discount.\n',
          );
          int innerChoice = int.parse(stdin.readLineSync()!);
          switch (innerChoice) {
            case 1:
              firstShop.showProducts();
              print('Enter a product name to add to cart :');
              String pName = stdin.readLineSync()!;
              print('Enter the desired QTY :');
              int pQty = int.parse(stdin.readLineSync()!);
              firstShop.products.forEach((p) {
                if (p.name == pName) {
                  if (p.quantity < pQty) {
                    print('No Enough pieces');
                  } else {
                    cart.addProduct(
                      firstShop.products[firstShop.searchProductByName(pName)!],
                    );
                    print('Product added to cart');
                    p.quantity -= pQty;
                  }
                }
              });
              break;
            case 2:
              print('Enter a product name to remove from cart :');
              String pName = stdin.readLineSync()!;
              cart.removeProduct(pName);
              print('Product removed from cart');
              break;
            case 3:
              print('Total price : ${cart.totalPrice()}');
              break;
            case 4:
              print('Total after discount : ${cart.totalAfterDiscount()}');
              break;
            case 0:
              break;
            default:
              print('Invalid choice');
          }
        } else {
          print('User not found');
        }
        break;

      default:
        print('Invalid choice');
    }

    print('Do you want to make another operation (yes/no): ');
    ch = stdin.readLineSync()!;
  } while (ch == 'yes');
}



// import 'dart:io';
// import 'employeee.dart';
//
// main() {
//   List<Employee> emps = [];
//   List<String> departs = [];
//   print("please enter number of employees");
//   int num = int.parse(stdin.readLineSync()!);
//   for (int i = 0; i < num; i++) {
//     print("please enter empcode of employee ${i + 1}");
//     int empcode = int.parse(stdin.readLineSync()!);
//     print("please enter name of employee ${i + 1}");
//     String name = stdin.readLineSync()!;
//     print("please enter salary of employee ${i + 1}");
//     double salary = double.parse(stdin.readLineSync()!);
//     print("please enter number of departs of employee ${i + 1}");
//     int n = int.parse(stdin.readLineSync()!);
//     for (int j = 0; j < n; j++) {
//       print("please enter depart of employee ${i + 1}");
//       String depart = stdin.readLineSync()!;
//       departs.add(depart);
//       emps.add(Employee(
//           empcode: empcode, name: name, salary: salary, departs: departs));
//     }
//   }
//   emps.forEach((obj) {
//     obj.printData();
//   });
//   Employee maxEmp = emps[0];
//   Employee minEmp = emps[0];
//   double totalSalary = 0;
//   emps.forEach((element) {
//     totalSalary += element.salary;
//     if (element.salary > maxEmp.salary) {
//       maxEmp = element;
//     }
//     if (element.salary < minEmp.salary) {
//       minEmp = element;
//     }
//   });
//   double avgSalary = totalSalary / emps.length;
//   print("employee with max salary: ${maxEmp.name} : ${maxEmp.salary}");
//   print("employee with min salary:: ${minEmp.name} : ${minEmp.salary}");
//   print("total of salaries: $totalSalary");
//   print("average salary: $avgSalary");
// }