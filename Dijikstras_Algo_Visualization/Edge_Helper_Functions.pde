// Find the edge connecting two nodes
Edge findEdge(Node a, Node b) {
  for ( Edge edge : Edges ) {                         // Loop through all edges
    if ( ( edge.nodeA == a && edge.nodeB == b ) ) {   // Check if the edge connects the given nodes
      return edge;                                    // Return the edge if found
    }
  }
  return null; // Return null if no edge connects the nodes
}


// Remove the decimal part ( everything after the decimal point, inclusive ) from a float
int removeDecimals( float f ) {
  String s = str( f );                       // Convert the float to a string
  int indexOfDemicalPoint = s.indexOf(".");  // Find the position of the decimal point
  s.substring( 0, indexOfDemicalPoint );     // Extract the integer part as a substring
  return int( s );                           // Convert the string back to an integer and return
}


boolean deleteEdge = false; // Flag to indicate edge deletion

// Delete the edge between two nodes
void deleteEdge( Node startingNode, Node endingNode ) {
  for ( Edge e : Edges ) { // Loop through all edges
    if ( ( e.nodeA == startingNode && e.nodeB == endingNode ) || ( e.nodeB == startingNode && e.nodeA == endingNode ) ) {
      e.delete(); // Delete the edge if it matches the given nodes
    }
  }
  
}


// Calculate how many paths the algorithm needs to go through (to avoid stack overflow issues)
boolean notTooMuchPaths( Node startingNode ) {
  //int initialFactor = 0; // Initialize the factor to count paths
  
  //// Count the number of edges starting from the initial node
  //for ( Edge e : Edges ) { 
  //  if ( e.nodeA == startingNode ) {
  //    initialFactor += 1; // Increment the factor for each outgoing edge
  //  }
  //}
  
  //// For each other node, multiply the initial factor by the number of edges shooting out from the node
  //for ( Node n : Nodes ) {
  //  if ( n != startingNode ) {
  //    int connectedEdge = 0;   // Variable to store the count of edges from this node
  //    for ( Edge e : Edges ) { // Loop through all edges
  //      if ( e.nodeA == n ) {  // If the edge starts from this node
  //        connectedEdge += 1;  // Increment the count of outgoing edges
  //      }
  //    }
  //    if ( connectedEdge != 0 ) { 
  //      initialFactor *= connectedEdge; // Multiply the factor by the number of outgoing edges
  //    }
  //  }
  //}
  
  //// Return true if there are fewer than 80 paths; otherwise, return false
  //if ( initialFactor < 70 ) { 
  //  return true; // Algorithm can run without stack overflow
  //} 
  //else { 
  //  return false; // Risk of stack overflow
  //}
  return true;
}
