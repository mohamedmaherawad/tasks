// ==================== Task 1: Bank Account ====================
class BankAccount {
  String _accountHolder;
  String _accountNumber;
  double _balance;

  BankAccount(this._accountHolder, this._accountNumber, double balance)
      : _balance = balance < 0 ? 0 : balance;

  String get accountHolder => _accountHolder;
  String get accountNumber => _accountNumber;
  double get balance => _balance;

  set accountHolder(String value) {
    if (value.trim().isEmpty) {
      print('Error: Account holder name cannot be empty.');
      return;
    }
    _accountHolder = value.trim();
  }

  void deposit(double amount) {
    if (amount <= 0) {
      print('Deposit failed: Amount must be greater than zero.');
      return;
    }
    _balance += amount;
  }

  void withdraw(double amount) {
    if (amount <= 0) {
      print('Withdraw failed: Amount must be greater than zero.');
      return;
    }
    if (amount > _balance) {
      print('Withdraw failed: Insufficient balance.');
      return;
    }
    _balance -= amount;
  }
}

// ==================== Task 2: Employee Management ====================
class Employee {
  String _name;
  String _employeeId;
  double _salary;
  String _department;

  Employee(this._name, this._employeeId, double salary, this._department)
      : _salary = salary < 0 ? 0 : salary;

  String get name => _name;
  String get employeeId => _employeeId;
  double get salary => _salary;
  String get department => _department;

  set salary(double value) {
    if (value < 0) {
      print('Error: Salary cannot be negative.');
      return;
    }
    _salary = value;
  }

  void displayInfo() {
    print(
      'ID: $_employeeId | Name: $_name | Department: $_department | Salary: $_salary',
    );
  }

  void increaseSalary(double amount) {
    if (amount <= 0) {
      print('Salary increase failed: Amount must be greater than zero.');
      return;
    }
    _salary += amount;
  }
}

// ==================== Task 3: Animal ====================
class Animal {
  String name;
  int age;

  Animal(this.name, this.age);

  void eat() {
    print('The animal is eating.');
  }

  void makeSound() {
    print('Some animal sound.');
  }
}

class Dog extends Animal {
  Dog(super.name, super.age);

  @override
  void makeSound() {
    print('Woof Woof');
  }
}

class Cat extends Animal {
  Cat(super.name, super.age);

  @override
  void makeSound() {
    print('Meow');
  }
}

class Bird extends Animal {
  Bird(super.name, super.age);

  @override
  void makeSound() {
    print('Tweet Tweet');
  }
}

// ==================== Task 4: Student Class ====================
class Student {
  String _name;
  String _studentId;
  double _grade;

  Student(this._name, this._studentId, double grade)
      : _grade = (grade >= 0 && grade <= 100) ? grade : 0;

  String get name => _name;
  String get studentId => _studentId;
  double get grade => _grade;

  set name(String value) {
    if (value.trim().isEmpty) {
      print('Error: Student name cannot be empty.');
      return;
    }
    _name = value.trim();
  }

  set grade(double value) {
    if (value < 0 || value > 100) {
      print('Error: Grade must be between 0 and 100.');
      return;
    }
    _grade = value;
  }

  void displayDetails() {
    print('ID: $_studentId | Name: $_name | Grade: $_grade');
  }
}

// ==================== Task 5: Employee ====================
class StaffEmployee {
  String name;
  String employeeId;
  double _salary;

  StaffEmployee(this.name, this.employeeId, double salary)
      : _salary = salary < 0 ? 0 : salary;

  double get salary => _salary;

  set salary(double value) {
    if (value < 0) {
      print('Error: Salary cannot be negative.');
      return;
    }
    _salary = value;
  }

  void displayRole() {
    print('I am an Employee');
  }

  void displayInfo() {
    print('ID: $employeeId | Name: $name | Salary: $_salary');
  }
}

class Manager extends StaffEmployee {
  int teamSize;

  Manager(super.name, super.employeeId, super.salary, this.teamSize);

  @override
  void displayRole() {
    print('I am a Manager');
  }

  @override
  void displayInfo() {
    super.displayInfo();
    print('Team Size: $teamSize');
  }
}

class Developer extends StaffEmployee {
  String programmingLanguage;

  Developer(
    super.name,
    super.employeeId,
    super.salary,
    this.programmingLanguage,
  );

  @override
  void displayRole() {
    print('I am a Developer');
  }

  @override
  void displayInfo() {
    super.displayInfo();
    print('Programming Language: $programmingLanguage');
  }
}

void main() {
  // ==================== Task 1 Test ====================
  BankAccount acc1 = BankAccount('Mohamed Maher', 'ACC-001', 5000);
  BankAccount acc2 = BankAccount('Sara Ahmed', 'ACC-002', 2000);

  acc1.deposit(1500);
  acc1.withdraw(2000);
  acc1.withdraw(10000); // Rejected
  acc1.deposit(-50); // Rejected

  acc2.deposit(500);
  acc2.withdraw(700);
  acc2.accountHolder = 'Sara Hassan';

  print('${acc1.accountHolder} (${acc1.accountNumber}) -> Balance: ${acc1.balance}');
  print('${acc2.accountHolder} (${acc2.accountNumber}) -> Balance: ${acc2.balance}');

  // ==================== Task 2 Test ====================
  Employee emp1 = Employee('Ali Hassan', 'EMP-101', 12000, 'IT');
  Employee emp2 = Employee('Mona Adel', 'EMP-102', 15000, 'HR');
  Employee emp3 = Employee('Omar Tarek', 'EMP-103', 10000, 'Finance');

  emp1.increaseSalary(2500);
  emp2.salary = -1000; // Rejected

  emp1.displayInfo();
  emp2.displayInfo();
  emp3.displayInfo();

  // ==================== Task 3 Test ====================
  Dog dog = Dog('Max', 3);
  Cat cat = Cat('Luna', 2);
  Bird bird = Bird('Kiwi', 1);

  dog.eat();
  dog.makeSound();

  cat.eat();
  cat.makeSound();

  bird.eat();
  bird.makeSound();

  // ==================== Task 4 Test ====================
  Student student = Student('Mohamed', 'STU-201', 80);
  student.displayDetails();

  student.name = 'Mohamed Maher';
  student.grade = 92;
  student.displayDetails();

  student.grade = 150; // Invalid -> error message, not updated
  student.displayDetails();

  // ==================== Task 5 Test ====================
  Manager manager = Manager('Karim', 'M-01', 25000, 6);
  Developer dev1 = Developer('Salma', 'D-01', 18000, 'Dart/Flutter');
  Developer dev2 = Developer('Youssef', 'D-02', 17500, 'Kotlin');

  manager.displayInfo();
  manager.displayRole();

  dev1.displayInfo();
  dev1.displayRole();

  dev2.displayInfo();
  dev2.displayRole();
}