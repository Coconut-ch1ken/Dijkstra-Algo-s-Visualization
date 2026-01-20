color nodeNormalColor = color(0, 126, 255, 255);  // Default node color (blue)
color nodeHangedColor = color(0, 126, 255, 150);  // Node with reduced alpha (highlighted state)
color nodeSelectedColor = color(50, 255, 0, 150); // Node when selected (green with transparency)
color animatedColor = color(255, 255, 0, 255);    // Node during animation (yellow)
color finishedColor = color(0, 255, 0, 255);      // Node when finished (green)
color borderColor = color(255);                   // Border color (white)
float diameter = 150;                             // Diameter of the node

class Node extends Element {
  PVector position;          // Position of the node
  String shortestDistance;   // Shortest distance (used in Dijkstra's algorithm)
  Node previousNode;         // Previous node in the shortest path
  ArrayList<Node> nextNodes; // Neighbors of this node
  boolean finished;          // Whether the node is marked as "finished"
  int visitedTimes;
  
  // Constructor: Initialize the node
  Node( String name, float x, float y ) {
    super(name);                     // Call the parent constructor to set the name
    this.position = new PVector( x, y ); // Set the position of the node
    this.shortestDistance = "∞";     // Set initial distance to infinity
    this.previousNode = null;        // No previous node initially
    this.nextNodes = new ArrayList<Node>(); // Initialize an empty list of neighbors
    this.finished = false;           // Node is not finished by default
    this.visitedTimes = 0;
  }
  
  
  // Display the node
  void display() {
    // Determine the node's color based on its status
    if ( this.status.equals("hanged") ) this.colour = nodeHangedColor; 
    else if ( this.status.equals("selected") ) this.colour = nodeSelectedColor; 
    else if ( this.status.equals("visited") ) this.colour = animatedColor; 
    else if ( this.status.equals("finished") ) this.colour = finishedColor; 
    else {
      this.colour = nodeNormalColor; // Default color if no specific status is set
      this.status = "null";          // Reset status to "null"
    }
    
    fill( this.colour );                                     // Set fill color for the node
    stroke( borderColor );                                   // Set border color for the node
    circle( this.position.x, this.position.y, diameter );    // Draw the node as a circle
    label();                                                 // Add a label to the node
  }
  
  
  // Label the node
  void label() {
    fill(0);                    // Text color (black)
    textSize(30);               // Text size
    textAlign(CENTER, CENTER);  // Center-align the text
    String labelText;

    if ( mode.equals("animate") ) { // If in animation mode
      if ( this.status.equals("visited") ) { // If the node is visited
        labelText = "Name: " + this.name + "\n"
                  + "Prev: " + ( this.previousNode != null ? this.previousNode.name : "None" ) + "\n"
                  + "Dist: " + this.shortestDistance;
      } 
      
      else { // Default label for unvisited nodes
        labelText = "Name: " + this.name + "\n"
                  + "Prev: null\n"
                  + "Dist: ∞";
      }
    } 
    
    
    else if ( mode.equals("edit") ) {   // If in edit mode
      labelText = "Name: " + this.name; // Only display the name
    } 
    
    else {
      labelText = "error"; // Fallback label in case of an unexpected mode
    }

    text( labelText, this.position.x, this.position.y ); // Display the label at the node's position
  }
  
  
  // Delete the node
  void delete() {
    Nodes.remove(this); // Remove the node from the global Nodes list
  }
  
  
  // Find and set the neighboring nodes
  void findNextNodes() {
    this.nextNodes = new ArrayList<Node>(); // Clear the current list of neighbors
    for ( Edge e : Edges ) {                // Loop through all edges
      if ( e.nodeA == this ) {              // Check if the edge starts from this node
        this.nextNodes.add( e.nodeB );      // Add the connected node as a neighbor
      }
    }
  }
  
  
  // Create a copy of the node with a given status
  Node makeCopy( String s ) {
    Node copyOftheCurrentNode = new Node( this.name, this.position.x, this.position.y ); // Create a new node with the same name and position
    copyOftheCurrentNode.status = s;                   // Set the status of the copied node
    copyOftheCurrentNode.shortestDistance = this.shortestDistance; // Copy the shortest distance
    copyOftheCurrentNode.previousNode = this.previousNode;         // Copy the previous node
    copyOftheCurrentNode.nextNodes = this.nextNodes;               // Copy the neighbors
    return copyOftheCurrentNode;                                   // Return the copied node
  }
}
