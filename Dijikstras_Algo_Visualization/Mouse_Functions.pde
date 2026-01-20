Node selectedNodeOne = null; // First selected node
Node selectedNodeTwo = null; // Second selected node
Edge selectedEdge = null;    // Selected edge
boolean dragged, clickedOnElement; // Flags for dragging and clicking states


// Handle mouse clicks
void mouseClicked() {
  if ( mode.equals("edit") ) {
    if ( mouseButton == LEFT ) {
      clickedOnElement = false;
      
      for ( Node n : Nodes ) {
        if ( isMouseOver(n) ) {
          clickedOnElement = true;
          n.status = "selected";
          
          if ( selectedNodeOne == null ) { // If no nodes have been selected yet
            selectedNodeOne = n;          // Select the current node as the first node
          } 
          
          else if ( selectedNodeTwo == null ) {
            selectedNodeTwo = n;          // Select the current node as the second node
          }
          break;
        }
      }
      
      if ( !clickedOnElement ) {
        addNewNode( mouseX, mouseY ); // Add a new node at the mouse position
      }
    }
    
    if ( mouseButton == RIGHT ) {
      deleteNode = true; // Set the flag to delete a node
    }
  }
}


// Handle mouse dragging
void mouseDragged() {
  if ( mode.equals("edit") ) {
    dragged = false;
    for ( Node n : Nodes ) {
      if ( isMouseOver(n) && dragged == false ) {
        n.status = "dragged";           // Mark the node as being dragged
        dragged = true;                 // Prevent multiple drags
        n.position = new PVector( mouseX, mouseY ); // Update the node's position
      }
    }
  }
}


// Handle mouse release
void mouseReleased() {
  dragged = false; // Reset the dragging state
}


// Handle key presses
void keyPressed() {
  if ( key == 'h' || key == 'H' ) { // Press 'H' to toggle instructions
    debug();
  }
}
