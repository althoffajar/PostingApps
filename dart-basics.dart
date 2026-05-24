// Running a dart file
// $cd path/to/your/folder
// dart run filename.dart

void main() {
  print('--- Starting Dart Notes ---');
  
  // Calling the functions
  showVariablesAndOperations();
  showListOperations();

  // Creating an object
  var myCar = Car('Toyota', 2024, 4);
  myCar.drive(); // Output: The 4-door Toyota car cruises smoothly.
}

// Function 1: Variables & Operations
void showVariablesAndOperations() {
   // Variables
  var name = 'Alex';         // Inferred as String
  String city = 'Jakarta';   // Explicitly typed
  int age = 25;
  double height = 1.75;
  bool isCoding = true;

   // Constants (Variables that can't change)
  final currentYear = 2026;  // Set once at runtime
  const pi = 3.14159;        // Set at compile-time (hardcoded)

   // Basic Operations
  int sum = 10 + 5;
  double division = 10 / 3;  // Outputs 3.333...
  int integerDivision = 10 ~/ 3; // Outputs 3 (drops the decimal)
  
  print(name); print(city); print(age); print(height); print(isCoding); 
  print(currentYear); print(pi); print(currentYear); print(pi);
  print(sum + (division - integerDivision));
}

// Function 2: List Operations
void showListOperations() {
  print('\n== List Operations ==');
  List<String> fruits = ['Apple', 'Banana', 'Orange'];
  fruits.add('Mango');

  // List Operations
  fruits.add('Mango');          // Adds to end
  fruits.remove('Banana');      // Removes item
  
  
  print(fruits[0]);             // Access by index (Apple)
  print(fruits.length); 
  print('Fruits: $fruits');

  // High-order functions (Functional features)
  print(fruits.map((f) => f.toUpperCase()).toList());
  print(fruits.where((f) => f.length > 5).toList()); // Like "filter" in JS
}

void tupples() {
  // Positional Record (Basic Tuple)
  var userTuple = ('Alice', 28, true);
  print(userTuple.$1); // Accesses 'Alice' (Note: 1-indexed!)

  // Named Record 
  var point = (x: 10, y: 20);
  print(point.x); // Accesses 10

  // Destructuring a Record
  final (name, userAge, _) = userTuple; 
  print(name); // 'Alice'
}

void dictionaries () {
  // Creating a Map
  Map<String, String> capitals = {
    'USA': 'Washington D.C.',
    'China': 'Beijing',
    'Russia' : 'Moscow',
    'Brazil' : 'Brasilia',
    'India' : 'New Delhi'
  };
  // Map Operations
  capitals['UK'] = 'London';               // Adding/Updating
  print(capitals['India']);            // Accessing value -> 'Jakarta'
  print(capitals.containsKey('Japan'));    // true
  
  // Iterating a Map
  capitals.forEach((country, capital) {
    print('$capital is the capital of $country');
    });
}

void ControlFlow () {
  //Declaring the variables
  int age = 16;
  List <String> fruits = ['bananas', 'oranges', 'apples'];
  
  // Standard If-Else
  if (age >= 18) {
    print('Adult');
    } else {print('Minor');}
  
  // Standard For loop and For-in loop (Best for collections)
  for (int i = 0; i < 3; i++) {print(i);}  
  for (var fruit in fruits) {print(fruit);}
  
  // Modern Switch Expression (Pattern Matching)
  String trafficLight = 'red';
  String action = switch (trafficLight) {
    'red' => 'Stop',
    'yellow' => 'Slow down',
    'green' => 'Go',
    _ => 'Unknown' // Default fallback
    };
  print(action);
}

// Defining a Class
class Vehicle {
  // Properties
  String brand;
  int year;

  // Constructor (Using syntactic sugar shortcut)
  Vehicle(this.brand, this.year);

  // Method
  void drive() {
    print('$brand is moving!');
  }
}

// Inheritance
class Car extends Vehicle {
  int doors;

  // Calling the parent constructor via 'super'
  Car(String brand, int year, this.doors) : super(brand, year);

  // Overriding a method
  @override
  void drive() {
    print('The $doors-door $brand car cruises smoothly.');
  }
}