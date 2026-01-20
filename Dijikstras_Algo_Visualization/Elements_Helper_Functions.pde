// This tab contains helper functions that manipulate both Node and Element instances

// Update and redraw nodes and edges
void update() {
  for ( int i = 0; i < Edges.size(); i++ ) {
    Edge e = Edges.get(i);
    e.display(); // Display each edge
  }
  
  for ( int i = 0; i < Nodes.size(); i++ ) {
    Node n = Nodes.get(i);
    n.display(); // Display each node
  }
}


// Check if the mouse is over a given node
boolean isMouseOver( Node n ) {
  float distance = dist( mouseX, mouseY, n.position.x, n.position.y ); // Calculate distance between the mouse and the node
  return distance < this.diameter / 2;                                // Return true if the mouse is within the node's radius
}


// Initialize nodes and edges
void initializeElements() {
  // Create nodes with the given coordinates

  // Add nodes to the Nodes ArrayList
  Node n1 = new Node("n1", 200, 450);
  Node n2 = new Node("n2", 400, 200);
  Node n3 = new Node("n3", 400, 700);
  Node n4 = new Node("n4", 800, 450);
  Node n5 = new Node("n5", 1000, 200);
  Node n6 = new Node("n6", 1000, 700);
  Node n7 = new Node("n7", 1400, 450);
  Nodes.add( n1 );
  Nodes.add( n2 );
  Nodes.add( n3 );
  Nodes.add( n4 );
  Nodes.add( n5 );
  Nodes.add( n6 );
  Nodes.add( n7 );
  
  // Create and add edges to the Edges ArrayList

  Edges.add( new Edge(n1, n2) );
  Edges.add( new Edge(n1, n3) );
  Edges.add( new Edge(n1, n4) );
  Edges.add( new Edge(n2, n4) );
  Edges.add( new Edge(n3, n4) );
  Edges.add( new Edge(n4, n5) );
  Edges.add( new Edge(n4, n6) );
  Edges.add( new Edge(n5, n7) );
  Edges.add( new Edge(n6, n7) );
  
  //// Add nodes to the Nodes ArrayList
  //Node n1 = new Node("n1", 200, 450);
  //Node n2 = new Node("n2", 400, 200);
  //Node n4 = new Node("n4", 800, 450);
  //Node n5 = new Node("n5", 1000, 200);
  //Node n7 = new Node("n7", 1400, 450);
  //Nodes.add( n1 );
  //Nodes.add( n2 );
  //Nodes.add( n4 );
  //Nodes.add( n5 );
  //Nodes.add( n7 );
  
  //// Create and add edges to the Edges ArrayList

  //Edges.add( new Edge(n1, n4) );
  //Edges.add( new Edge(n2, n4) );
  //Edges.add( new Edge(n5, n2) );
  //Edges.add( new Edge(n4, n5) );
  //Edges.add( new Edge(n4, n7) );
  
  
  
  // Update the nextNodes ArrayList for all nodes
  for ( Node n : Nodes ) {
    n.findNextNodes();
  }
}


// Draw a circle at the specified position
void drawCircle( PVector p, float diameter ) {
  fill(0);                                 // Set the fill color to black
  noStroke();                              // Disable the outline (stroke)
  ellipse( p.x, p.y, diameter, diameter ); // Draw the circle
}


// Debugging function to print all elements to the console
void debug() {
  for ( Element e : instancesToBeAnimated ) {
    if ( e instanceof Node ) {
      Node node = (Node) e; // Safely cast the element to a Node
      println( "Node " + node.name ); // Print the node's name
    } 
    
    else if ( e instanceof Edge ) {
      Edge edge = (Edge) e;  // Safely cast the element to an Edge
      println( edge.name );  // Print the edge's name
    }
    println( e.status );     // Print the status of the element
    println();
  }
}

String startingNodeNamePromptText = "Starting Node ( Default is n1 )"; // Prompt text for the starting node
String endingNodeNamePromptText = "Ending Node ( Default is n7 )";     // Prompt text for the ending node

// Restart the animation and reset variables
void restart() {
  loop();                            // Resume the animation loop
  mode = "edit";                     // Switch back to edit mode
  animationIndex = 0;                // Reset animation index
  firstFrame = true;                 // Reset the first frame flag
  finishedAnimation = false;         // Reset animation completion flag
  destinationReached = false;        // Reset destination status
  frameRate(60);                     // Restore default frame rate
  animatedInstances = new ArrayList<Element>();     // Clear animated instances
  instancesToBeAnimated = new ArrayList<Element>(); // Clear animation queue
  startingNodeNamePromptText = "n1";                // Reset starting node prompt
  endingNodeNamePromptText = "n7";                  // Reset ending node prompt
  
  // Reset all nodes
  for ( Node n : Nodes ) {
    n.shortestDistance = "∞";            // Reset shortest distance to infinity
    n.previousNode = null;               // Clear previous node
    n.nextNodes = new ArrayList<Node>(); // Clear nextNodes list
    n.finished = false;                  // Reset finished status
  }
}
