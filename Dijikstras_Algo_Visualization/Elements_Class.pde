// The only purpose of this class is to make using an ArrayList to contain both node and edge objects (for easier animation process) possible

abstract class Element {
  String name;   // Name of the element
  color colour;  // Color of the element
  String status; // Status of the element
  
  // Constructor
  Element( String name ) {
    this.name = name;
    this.status = "null"; // Default status
  }
  
  // Abstract method to enforce display implementation in child classes
  abstract void display();
  
  
}
