color edgeNormalColor = color(0);                // Default edge color (black)
color edgeVisitedColor = color(255, 0, 0);       // Color for visited edges (red)
color edgeGoingThroughColor = color(0, 0, 255);  // Color for edges being processed (blue)

class Edge extends Element {
  Node nodeA, nodeB; // The two nodes connected by the edge
  float distance;    // Distance between the two nodes
  
  // Constructor: Initialize an edge connecting two nodes
  Edge(Node a, Node b) {
    super("Edge-" + a.name + "-" + b.name); // Generate a unique name for the edge
    this.nodeA = a;                         // First node connected by the edge
    this.nodeB = b;                         // Second node connected by the edge
    this.distance = dist( a.position.x, a.position.y, b.position.x, b.position.y ); // Calculate the distance
  }
  
  
  // Display the edge
  void display() {
    // Determine the edge's color based on its status
    if ( status.equals("visited") ) this.colour = edgeVisitedColor;      // Visited edge color
    else if ( status.equals("goingThrough") ) this.colour = edgeGoingThroughColor; // Processing edge color
    else this.colour = edgeNormalColor;                                 // Default edge color
    
    stroke( this.colour ); // Set the stroke color for the edge
    
    // Calculate the radius of the nodes
    float radius = diameter / 2;
    
    // Calculate the direction of the edge (unit vector)
    float dx = nodeB.position.x - nodeA.position.x; // Horizontal distance
    float dy = nodeB.position.y - nodeA.position.y; // Vertical distance
    distance = dist( nodeA.position.x, nodeA.position.y, nodeB.position.x, nodeB.position.y ); // Update distance
    
    // Scale the direction to stop at the edges of the nodes
    float startX = nodeA.position.x + ( dx / distance ) * radius; // Start point on node A's edge
    float startY = nodeA.position.y + ( dy / distance ) * radius;
    float endX = nodeB.position.x - ( dx / distance ) * radius;   // End point on node B's edge
    float endY = nodeB.position.y - ( dy / distance ) * radius;
    
    // Draw the line part of the arrow
    line( startX, startY, endX, endY );
    
    // Calculate the angle of the arrow
    float angle = atan2( dy, dx ); // Angle between the two nodes
    
    // Define arrowhead size
    float arrowSize = 10;
    
    // Calculate the arrowhead points
    float x1 = endX - arrowSize * cos( angle - PI / 6 ); // Left side of arrowhead
    float y1 = endY - arrowSize * sin( angle - PI / 6 );
    float x2 = endX - arrowSize * cos( angle + PI / 6 ); // Right side of arrowhead
    float y2 = endY - arrowSize * sin( angle + PI / 6 );
    
    // Draw the arrowhead as a triangle
    fill( this.colour ); // Set the fill color for the arrowhead
    noStroke();          // Remove the outline for the arrowhead
    triangle( endX, endY, x1, y1, x2, y2 ); // Draw the arrowhead
    
    // Display label for distance
    label(); // Call the label function to show edge information
  }
  
  
  // Label the edge's information (e.g., distance)
  void label() {
    fill(0);                        // Set text color to black
    textAlign(CENTER, CENTER);      // Center the text
    float midX = ( nodeA.position.x + nodeB.position.x ) / 2; // Calculate midpoint X
    float midY = ( nodeA.position.y + nodeB.position.y ) / 2; // Calculate midpoint Y
    text( removeDecimals(distance), midX, midY );            // Display the distance between the nodes
  }
  
  
  // Delete the edge instance
  void delete() {
    Edges.remove( this ); // Remove the edge from the Edges list
  }
  
  
  // Create a copy of the edge instance with a given status
  Edge makeCopy( String s ) {
    Edge copyOftheCurrentEdge = new Edge( this.nodeA, this.nodeB ); // Create a copy with the same nodes
    copyOftheCurrentEdge.status = s;                               // Set the status for the copied edge
    copyOftheCurrentEdge.distance = this.distance;                 // Copy the distance
    return copyOftheCurrentEdge;                                   // Return the copied edge
  }
  
}
