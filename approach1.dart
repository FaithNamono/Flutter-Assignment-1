// Assignment 1
// create the same program without using a list and ensure that the attributes of the class are required 
//Approach one: (dont use null safety) 
//Approach two:(make use of the program and ensure that the properties must not be in alist)(make sure the attributes of the class are nullable with a default value to ensure that u dont any null pointer exemptions), 
//Approach three: utilise the same program to have alist to store the marks and the properties of the class in this approach are required, the average mark function must use a beginner approach) 
//ensure that all approaches utilise a constructor 

//Answers
// Approach 1
class Student {
  String name = "Faith";
  int data_structures = 60;
  int flutter = 40;
  int data_science = 70;
  //method to calculate the average  
  double calculateAverage(){
    return (data_structures + flutter + data_science)/3;
  }
  // method to get the grade
  String getGrade() {
    double avg =calculateAverage();
    if (avg >=80){
      return "A";
    }
    else if (avg >=70){
      return "B";

    }
    else if (avg>=60){
      return "C";
    }
    else if (avg>=50){
      return "D";
    }
    else if (avg >= 40) {
      return "E";
    } else {
      return "F";
    }
  }
// method for displaying results
  void displayResults(){
    print("My name is $name and my average mark is ${calculateAverage().toStringAsFixed(2)} and I fall under grade${getGrade()}");
    }
}
void main() {
  Student student = Student();// constructor creates student object.
  // Display results
  student.displayResults();}