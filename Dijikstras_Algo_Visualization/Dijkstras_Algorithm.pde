Node nodeWhoseFinishedStatusIsAwaitToBeCanceled; // Node whose finished status is pending reset
Node n1, n2, n3, n4, n5, n6, n7;                 // Nodes used in the graph
Node startingNode, endingNode;                   // Starting and ending nodes for Dijkstra's Algorithm
boolean destinationReached = false;              // Flag to indicate if the destination is reached

int roundsLeftForTheNodeWhoseFinishedStatusIsAwaitToBeCanceledWillBeCanceled = 1; // Countdown for resetting finished status


// Entry point for the algorithm
void startDijkstra( Node startingNode, Node destination ) { //<>//
  if ( notTooMuchPaths(startingNode) ) {                      // Check if there are too many paths to compute //<>//
    startingNode.shortestDistance = "0";                      // Initialize the starting node //<>//
    runDijkstra( startingNode, destination );                 // Call the recursive algorithm //<>//
  }  //<>//
  else { //<>//
    showTextOnScreen( "Too many paths to compute! Try reduce some" ); // Show an error message if there are too many paths //<>//
  } //<>//
} //<>//


// The main algorithm
void runDijkstra(Node currentNode, Node destination) { //<>//
  // Base case 1: if the destination node is reached, stop recursion //<>//
  if ( currentNode == destination ) { //<>//
    instancesToBeAnimated.add( currentNode.makeCopy("visited") ); // Add this node to the animation list //<>//
    currentNode.finished = true;                                  // Mark this node as "finished" //<>//
    nodeWhoseFinishedStatusIsAwaitToBeCanceled = currentNode;     // Store the node //<>//
    destinationReached = true;                                    // Mark destination as reached //<>//
    return; //<>//
  }

  // Base case 2: if the current node is already finished, stop recursion
  if ( currentNode.finished == true ) { //<>//
    instancesToBeAnimated.add( currentNode.makeCopy("visited") );  // Add this node to the animation list //<>//
    currentNode.finished = true;                                   // Mark this node as "finished" //<>//
    nodeWhoseFinishedStatusIsAwaitToBeCanceled = currentNode;      // Store the node //<>//
    return; //<>//
  }
  
  if ( currentNode.visitedTimes >= 10 ){
    return;
  }

  // Process the current node
  instancesToBeAnimated.add( currentNode.makeCopy("visited") ); // Add this node for animation //<>//
  currentNode.visitedTimes += 1;

  // Explore each neighbor of the current node
  for ( int i = 0; i < currentNode.nextNodes.size(); i++ ) { //<>//
    if ( i != 0 ) { //<>//
      instancesToBeAnimated.add( currentNode.makeCopy("visited") ); // Re-animate the current node //<>//
      instancesToBeAnimated.add( currentNode.makeCopy("visited") ); // Add another animation instance //<>//
    } //<>//

    Node neighbor = currentNode.nextNodes.get(i); // Get the neighboring node //<>//

    if ( neighbor.finished == false ) { //<>//
      // Find the edge connecting currentNode to neighbor //<>//
      Edge connectingEdge = findEdge( currentNode, neighbor ); //<>//
      if ( connectingEdge != null ) { //<>//
        instancesToBeAnimated.add( connectingEdge.makeCopy("goingThrough") ); // Add edge for animation //<>//
        instancesToBeAnimated.add( neighbor.makeCopy("visited") );            // Add neighbor for animation //<>//
        instancesToBeAnimated.add( connectingEdge.makeCopy("visited") );      // Mark the edge as visited //<>//

        // Update the information of the neighbor node //<>//
        float newDistance = float(currentNode.shortestDistance) + connectingEdge.distance; // Calculate the new distance //<>//
        if ( neighbor.shortestDistance.equals("∞") || newDistance < float(neighbor.shortestDistance) ) { //<>//
          neighbor.shortestDistance = str( removeDecimals(newDistance) ); // Update shortest distance //<>//
          neighbor.previousNode = currentNode;                            // Update previous node //<>//
        } //<>//

        // Recurse for the neighbor //<>//
        runDijkstra( neighbor, destination ); //<>//
      } //<>//
    } //<>//
  } //<>//
  
  // Manage the finish status of nodes //<>//
  if ( roundsLeftForTheNodeWhoseFinishedStatusIsAwaitToBeCanceledWillBeCanceled >= 1 ) {  // for every round that the node whose finished status is awaited to be canceled, make the roundsLeftForTheNodeWhoseFinishedStatusIsAwaitToBeCanceledWillBeCanceled variable decrease by 1 //<>//
    roundsLeftForTheNodeWhoseFinishedStatusIsAwaitToBeCanceledWillBeCanceled -= 1;        // decrement statement //<>//
  } //<>//
  
  if ( roundsLeftForTheNodeWhoseFinishedStatusIsAwaitToBeCanceledWillBeCanceled == 0 ) {  // when the roundsLeftForTheNodeWhoseFinishedStatusIsAwaitToBeCanceledWillBeCanceled variable is 0 //<>//
    roundsLeftForTheNodeWhoseFinishedStatusIsAwaitToBeCanceledWillBeCanceled = 1;         // cancel that node's finished status //<>//
    try { //<>//
      nodeWhoseFinishedStatusIsAwaitToBeCanceled.finished = false; // Reset finished status //<>//
    }  //<>//
    catch ( Exception e ) { //<>//
      // Handle exception silently //<>//
    } //<>//
  } //<>//
  
  currentNode.finished = false; // Reset the current node status //<>//
  instancesToBeAnimated.add( currentNode.makeCopy("visited") ); // Add current node for animation //<>//
} //<>//


// Print the shortest path
void printShortestPath(Node destination) {
  // Clear the screen and display a success message
  fill(0);                       // Set text color to black
  textSize(30);                  // Set text size
  textAlign(CENTER, CENTER);     // Center align text
  text( "Shortest Distance Found! Algorithm is Finished!", width / 2, 50 ); // Display message
  
  // Display the shortest path nodes
  textSize(25);                  // Adjust text size for path
  textAlign(CENTER, TOP);        // Align text to top center
  
  String path = "Path: ";
  path = collectPath( destination, path ); // Collect the path recursively
  text( path, width / 2, height - 50 );    // Print the full path
}


// Recursive helper to collect and return the shortest path nodes as a string
String collectPath(Node node, String path) {
  if ( node.previousNode != null ) {
    path = collectPath( node.previousNode, path ); // Add the previous nodes recursively
  }
  return path + node.name + " "; // Append the current node to the path
}
