void main(List<String> arguments) {
  // Student ebram = Student(schoolName: "miltiry secondary school",
  //     name: "Ebram Bahaa",
  //     age: 20,
  //     className: "third class ");
  // ebram.displayStudentSchoolInfo();
  // Person x = Student(
  //     name: "Ahmed", age: 20, schoolName: "main school", className: "third");
  // x = Teacher(age: 34);
  // x = Directory(age: 56);
  //
  // print("Login Screen");
  //
  // Error e = NoConnectionError(errorMessage: "no internet");
  //
  // e.printError();



  // Vehicle t = BMW(name: "Toyota",vehicleModel: "2026");


  screenLogin(RepoImplementation());
}

// inheritance
// class Person {
//   final String? name;
//   final int age;
//
//   Person({this.name, required this.age}) {
//     print("this class Person ");
//   }
//
//   void display() {
//     print("person name: $name");
//     print("person age: $age");
//   }
// }
//
// class Teacher extends Person {
//   Teacher({required super.age});
// }
//
// class Directory extends Person {
//   Directory({required super.age});
// }
//
// class Student extends Person {
//   final String schoolName;
//   final String className;
//
//   Student({
//     required this.schoolName,
//     required this.className,
//     super.name,
//     required super.age,
//   });
//
//   void displayStudentSchoolInfo() {
//     super.display();
//
//     print("Student school name: $schoolName");
//     print("Student class name: $className");
//   }
// }

// polymorphism - it's an result

// class Error {
//   final String errorMessage;
//
//   Error({required this.errorMessage});
//
//   void printError() {
//     print("Error class: $errorMessage");
//   }
// }
//
// class AuthError extends Error {
//   AuthError({required super.errorMessage});
//
//   @override
//   void printError() {
//     print("AuthError : $errorMessage");
//   }
// }
//
// class TypeError extends Error {
//   TypeError({required super.errorMessage});
//
//   @override
//   void printError() {
//     print("TypeError : $errorMessage");
//   }
// }
//
// class NoConnectionError extends Error {
//   NoConnectionError({required super.errorMessage});
//
//   @override
//   void printError() {
//     print("NoConnectionError : $errorMessage");
//   }
// }

/// Break to 9:20 pm

// Abstraction - التجريد

// abstract class Vehicle {
//   final String name;
//   final String? vehicleModel ;
//
//   Vehicle( {required this.name,this.vehicleModel,});
//
//   void maxSpeed();
//
//   void reaching120();
// }
//
// class Toyota extends Vehicle {
//   Toyota({required super.name});
//
//   @override
//   void maxSpeed() {
//     print("Max Speed is 320");
//   }
//
//   @override
//   void reaching120() {
//     print("in 3 min");
//   }
// }
//
// class BMW extends Vehicle {
//   BMW({required super.name,super.vehicleModel});
//
//   @override
//   void maxSpeed() {
//     print("Max Speed is 360");
//   }
//
//   @override
//   void reaching120() {
//     print("60 second");
//   }
// }



// SOLID principles

// Dependency inversion - كعس البعيات

// high lvl - low lvl

/// UI is the high lvl

 void screenLogin (BaseRepo repo ){

  repo.login("mo@mail.com", "123456789");

 }

 abstract class BaseRepo{

  void login (String email, String password);

}

class RepoImplementation extends BaseRepo{

  // this is low lvl
  @override
  void login(String email, String password) async{
    print("call Firebase with\nemail: $email\npassword: $password..... ");
   await Future.delayed(Duration(seconds: 3));

   print("login Successfully");
  }
}

// that's made separation of concerns


