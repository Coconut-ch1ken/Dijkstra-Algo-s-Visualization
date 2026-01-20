// Add a new node at the given coordinates
void addNewNode(float x, float y) {
  // First extract all node numbers from existing node names
  ArrayList<Integer> nodeNumbers = new ArrayList<Integer>(); // List to store node numbers
  for (Node n : Nodes) {
    if (n.name.startsWith("n")) { // Ensure the name starts with "n"
      try {
        int number = Integer.parseInt(n.name.substring(1)); // Extract the numerical part of the name
        nodeNumbers.add(number);                            // Add the number to the list
      } catch (NumberFormatException e) {
        // Ignore nodes with invalid names
      }
    }
  }

  // Then find the smallest available number for the new node
  int newNodeNumber = 1; // Default to n1 if no nodes exist
  boolean foundGap = false;
  for (int i = 1; i <= nodeNumbers.size(); i++) { // Look for gaps in the numbering
    if (!nodeNumbers.contains(i)) {
      newNodeNumber = i; // Use the smallest missing number
      foundGap = true;
      break;
    }
  }
  if (!foundGap) {
    // If all numbers are consecutive, assign the next number
    newNodeNumber = nodeNumbers.size() + 1;
  }

  // Lastly create and add the new node
  String newNodeName = "n" + newNodeNumber;    // Generate a name for the new node
  Node newNode = new Node(newNodeName, x, y);  // Create the new node with the specified coordinates
  Nodes.add(newNode);                          // Add the new node to the list
}


// Check and update the status of all nodes
void checkNodeStatus() {
  for (Node n : Nodes) {
    n.findNextNodes(); // Update the nextNodes ArrayList for all nodes

    // If the current node is not selected
    if (!n.status.equals("selected")) {
      if (isMouseOver(n)) {
        n.status = "hanged"; // Mark the node as "hanged" if the mouse is over it
      } 
      else {
        n.status = "null";   // Reset the status otherwise
      }
    } 

    // If at least one node is selected
    else {
      boolean edgeExist = false;
      if (selectedNodeTwo != null) {
        for (Edge e : Edges) {
          // Check if an edge already exists between the two selected nodes
          if ((e.nodeA == selectedNodeOne && e.nodeB == selectedNodeTwo) ||
              (e.nodeB == selectedNodeOne && e.nodeA == selectedNodeTwo)) {
            edgeExist = true;
          }
        }

        // Create a new edge between the selected nodes
        Edge ee = new Edge(selectedNodeOne, selectedNodeTwo);
        if (ee.distance != 0) Edges.add(ee); // Add edge if the nodes are not overlapping
        selectedNodeOne.status = "null";    // Reset the status of the first selected node
        selectedNodeTwo.status = "null";    // Reset the status of the second selected node
        selectedNodeOne = null;             // Clear the selection
        selectedNodeTwo = null;

        if (edgeExist) ee.delete(); // Remove duplicate edge if it already exists
      }
    }
  }
}


// Find a node by its name
Node findNodeByName(String name) {
  for (Node n : Nodes) { // Loop through all nodes
    if (n.name.equals(name)) { // Compare the node's name with the input string
      return n;                // Return the node if the names match
    }
  }
  return null; // Return null if no matching node is found
}


boolean deleteNode = false; // Flag to indicate whether to delete a node

// Delete the currently selected node
void deleteNode() {
  if (selectedNodeOne != null) {
    // Remove the selected node
    selectedNodeOne.delete();
    selectedNodeOne.status = "null"; // Reset the status of the node

    // Remove all edges connected to this node
    for (int i = Edges.size() - 1; i >= 0; i--) { // Iterate backward to safely modify the list
      Edge e = Edges.get(i);
      if (e.nodeA == selectedNodeOne || e.nodeB == selectedNodeOne) {
        Edges.remove(i); // Remove the edge if it is connected to the node
      }
    }

    // Clear the selection
    selectedNodeOne = null;
  }
  
  deleteNode = false; // Reset the deletion flag
}


// Set the default starting and ending nodes
void setDefaultNode() {
  for ( Node n : Nodes ) { 
    if ( n.name.equals("n1") ) { 
      startingNode = n; // Set the default starting node to n1
    }
    if ( n.name.equals("n7") ) { 
      endingNode = n; // Set the default ending node to n7
    }
  }
}
