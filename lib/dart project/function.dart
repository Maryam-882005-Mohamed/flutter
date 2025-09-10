import 'dart:io';

void main() {
  List<int> myList = [];
  fillList(myList);
  print("Your list is: $myList");
  showList(myList);
  int sum = sumList(myList);
  print("Sum of elements is $sum");
  double avg = average(myList);
  print("Average of elements is $avg");
  Map result = max_min(myList);
  print("Max is ${result['max']} and min is ${result['min']}");

}

void fillList(List<int> a) {
  print("Enter the number of elements:");
  int num = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < num; i++) {
    print("Please enter element ${i + 1}:");
    int element = int.parse(stdin.readLineSync()!);
    a.add(element);
  }
}

void showList(List<int> a) {
  a.forEach((element) {
    print(element);
  });
}

int sumList(List<int> a) {
  int sum = 0;
  a.forEach((element) {
    sum += element;
  });
  return sum;
}
double average(List<int> a) {
  int sum = 0;
  a.forEach((element) {
    sum += element;
  });
  return sum / a.length;
}
Map max_min(List<int> a) {
  int max = a[0];
  int min = a[0];
  for (int i = 0; i < a.length; i++) {
    if (a[i] > max) {
      max = a[i];
    }
    if (a[i] < min) {
      min = a[i];
    }
  }
  Map<String, int> result = {'max': max, 'min': min};
  return result;
}




