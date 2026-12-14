void main() {
  // ==================== Task 1: ==============
  List<String>? students;
  students = ['Ahmed', 'Sara', 'Mohamed', 'Omar', 'Mona'];

  students?.add('Ali');
  students?.remove('Omar');

  print('Number of students: ${students?.length ?? 0}');

  if (students != null && students.isNotEmpty) {
    print('First student: ${students.first}');
  } else {
    print('Student list is null or empty.');
  }

  print('----------------------------------------');

  // ==================== Task 2: ====================
  
  Set<int>? numbers;
  numbers = {};

  numbers?.addAll([10, 20, 30, 10, 40, 20]);
  print('Set values: $numbers');

  bool has30 = numbers?.contains(30) ?? false;
  print('Does 30 exist? $has30');

  numbers?.remove(20);
  print('Set after removing 20: ${numbers ?? "Set is null"}');

  print('----------------------------------------');

  // ==================== Task 3: ====================
  Map<String, double>? productPrices;
  productPrices = {
    'Laptop': 15000.0,
    'Mouse': 250.5,
    'Keyboard': 600.0,
  };
  print('Product names: ${productPrices?.keys}');

  print('Laptop price: ${productPrices?['Laptop']}');

  double tabletPrice = productPrices?['Tablet'] ?? 0.0;
  print('Tablet price: $tabletPrice');

  print('----------------------------------------');

  // ==================== Task 4: ====================
  greetUser('Mohamed');
  greetUser('Sara');
  greetUser(null);

  print('----------------------------------------');

  // ==================== Task 5:====================
  print('Age 1: ${calculateAge(2004)}');
  print('Age 2: ${calculateAge(1998)}');
  print('Age 3: ${calculateAge(null)}');
}

void greetUser(String? name) {
  if (name != null) {
    print('Hello, $name!');
  } else {
    print('Hello, Guest!');
  }
}

int calculateAge(int? birthYear) {
  if (birthYear != null) {
    return 2026 - birthYear;
  } else {
    return 0;
  }
}