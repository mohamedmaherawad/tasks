// ==================== Task 1: ====================
void printWelcome(String name, int age) {
  print('Welcome $name! You are $age years old.');
}

bool isAdult(int age) {
  return age >= 18;
}

// ==================== Task 2 ====================
num add(num a, num b) {
  return a + b;
}

num subtract(num a, num b) {
  return a - b;
}

num multiply(num a, num b) {
  return a * b;
}

double divide(num a, num b) {
  if (b == 0) {
    print('Error: Cannot divide by zero!');
    return 0;
  }
  return a / b;
}

// ==================== Task 3: ====================
double calculateTotal({
  required double subtotal,
  double discount = 0,
  double tax = 0,
}) {
  double discountAmount = subtotal * (discount / 100);
  double afterDiscount = subtotal - discountAmount;
  double taxAmount = afterDiscount * (tax / 100);
  return afterDiscount + taxAmount;
}

// ==================== Task 4: ====================
double calculateAverage(List<double> marks) {
  if (marks.isEmpty) return 0;

  double sum = 0;
  for (double mark in marks) {
    sum += mark;
  }
  return sum / marks.length;
}

double getHighestMark(List<double> marks) {
  if (marks.isEmpty) return 0;

  double highest = marks.first;
  for (double mark in marks) {
    if (mark > highest) {
      highest = mark;
    }
  }
  return highest;
}

double getLowestMark(List<double> marks) {
  if (marks.isEmpty) return 0;

  double lowest = marks.first;
  for (double mark in marks) {
    if (mark < lowest) {
      lowest = mark;
    }
  }
  return lowest;
}

int countPassedStudents(List<double> marks, {double passMark = 50}) {
  if (marks.isEmpty) return 0;

  int passedCount = 0;
  for (double mark in marks) {
    if (mark >= passMark) {
      passedCount++;
    }
  }
  return passedCount;
}

// ==================== Task 5:  ====================
int doubleNumber(int n) => n * 2;

int squareNumber(int n) {
  return n * n;
}

List<int> processNumbers(List<int> numbers, int Function(int) operation) {
  List<int> results = [];
  for (int number in numbers) {
    results.add(operation(number));
  }
  return results;
}

// ==================== Task 6:  ====================
class Student {
  String name;
  int age;
  double grade;

  Student(this.name, this.age, this.grade);
}

// ==================== Task 7:  ====================
class Product {
  String name;
  double price;
  int quantity;
  String? category;

  Product({
    required this.name,
    required this.price,
    required this.quantity,
    this.category,
  });
}

void main() {
  // ==================== Task 1 ====================
  String name = 'Ahmed';
  int age = 20;
  printWelcome(name, age);
  print('Is adult: ${isAdult(age)}');

  // ==================== Task 2 ====================
  print('Add: ${add(10, 5)}');
  print('Subtract: ${subtract(10, 5)}');
  print('Multiply: ${multiply(10, 5)}');
  print('Divide: ${divide(10, 5)}');
  divide(10, 0);

  // ==================== Task 3 ====================
  print(calculateTotal(subtotal: 1000));
  print(
    calculateTotal(
      subtotal: 1000,
      discount: 10,
    ),
  );
  print(
    calculateTotal(
      subtotal: 1000,
      discount: 10,
      tax: 14,
    ),
  );

  // ==================== Task 4 ====================
  List<double> marks = [85.0, 42.0, 91.5, 50.0, 67.0, 38.5, 76.0];
  print('Average: ${calculateAverage(marks)}');
  print('Highest: ${getHighestMark(marks)}');
  print('Lowest: ${getLowestMark(marks)}');
  print('Passed: ${countPassedStudents(marks)}');
  print('Empty list average: ${calculateAverage([])}');

  // ==================== Task 5 ====================
  List<int> numbers = [1, 2, 3, 4, 5];
  print(processNumbers(numbers, doubleNumber));
  print(processNumbers(numbers, squareNumber));

  // ==================== Task 6 ====================
  Student s1 = Student('Mohamed', 21, 92.5);
  Student s2 = Student('Salma', 20, 88.0);
  Student s3 = Student('Omar', 22, 79.5);
  print('Student 1: ${s1.name}, Age: ${s1.age}, Grade: ${s1.grade}');
  print('Student 2: ${s2.name}, Age: ${s2.age}, Grade: ${s2.grade}');
  print('Student 3: ${s3.name}, Age: ${s3.age}, Grade: ${s3.grade}');

  // ==================== Task 7 ====================
  Product p1 = Product(
    name: 'Laptop',
    price: 25000,
    quantity: 3,
    category: 'Electronics',
  );
  Product p2 = Product(
    name: 'Notebook',
    price: 45,
    quantity: 20,
  );
  print('Product 1: ${p1.name}, ${p1.price}, ${p1.quantity}, ${p1.category}');
  print('Product 2: ${p2.name}, ${p2.price}, ${p2.quantity}, ${p2.category}');
}