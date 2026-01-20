import g4p_controls.*; //<>//

// The array list containing all nodes
ArrayList<Node> Nodes = new ArrayList<Node>();
ArrayList<Edge> Edges = new ArrayList<Edge>();

// These are variables that determines the program's calculation
String mode = "edit";             // this determines how the program will run ( this program will respond differently based on different modes )
boolean showInstructions = true;  // this determines if instructions are the starting page of the program
boolean runnable = true;          // this boolean determines if the starting/ending nodes the user entered is valid
boolean defaultChanged = false;   // this boolean determines if the starting/ending nodes had been changed ( aka no longer in default state )

// These are arrays that contains element instances that will be used in animations
ArrayList<Element> animatedInstances = new ArrayList<Element>();
ArrayList<Element> instancesToBeAnimated = new ArrayList<Element>();

float animateSpeed = 1;

// Setup function
void setup() {
  size( 1600, 900 );          // Set the canvas size
  background( 255 );          // Set the background color to white
  createGUI();                // Initialize the GUI
  initializeElements();       // Initialize elements
  
  
}

int animationIndex = 0;             // Tracks current step in animation
boolean firstFrame = true;          // Flag for the first frame
boolean finishedAnimation = false;  // Flag to indicate animation completion


// Draw function
void draw() {
  background(255); // Clear the screen
  
  if ( mode.equals("edit") ) {
    if ( showInstructions == false ) {
      checkNodeStatus();  // Update node statuses
      update();           // Redraw all elements
      
      if ( deleteNode ) deleteNode();  // Handle deletions
    } 
    
    else {
      showInstructions();  // Display instructions
    }
  }
  
  else if ( mode.equals("animate") ) {
    if ( runnable ){
      
    
      frameRate( animateSpeed ); // Control the animation speed
      
      // If the animation is not finished
      if ( !finishedAnimation ) {
        
        // First frame setup
        if ( firstFrame ) {
          update();                       // Draw the static scene
          if ( !defaultChanged ){ setDefaultNode(); }
          startDijkstra( startingNode, endingNode ); // Start Dijkstra's algorithm
          firstFrame = false;             // Mark first frame as complete
        } 
        
        // Subsequent frames
        else {
          update();  // Draw the "background"
          // First pass: Draw all the edges first so that they will not cover the nodes up
          for ( Element e : animatedInstances ) {
            if ( e instanceof Edge ) e.display();
          }
          
          // Second pass: Draw only nodes
          for ( Element e : animatedInstances ) {
            if ( e instanceof Node ) e.display();
          }
          
          // Get the element instance that will be animated in this up-coming frame
          Element e = instancesToBeAnimated.get(animationIndex);
          
          // Check if this element is a node instance or not
          if ( e instanceof Node ) {
            Node n = (Node) e;                       // if it is
            drawCircle( n.position, diameter + 10 ); // then draw a black circle behind it to "highlight" it
          }
          
          e.display();              // show this element
          animatedInstances.add(e); // add this to animated elements
          
          animationIndex++; // move to the next element
          
          if ( animationIndex >= instancesToBeAnimated.size() ) finishedAnimation = true; // Mark animation as complete
        }
      } 
      
      // If the animation is done
      else {
        // If the destination is reached
        if ( destinationReached == true ) {
          printShortestPath( endingNode ); // Print the shortest path on the screen
          // First pass: Draw all the edges first so that they will not cover the nodes up
          for ( Element e : instancesToBeAnimated ) {
            if ( e instanceof Edge ) e.display();
          }
          
          // Second pass: Draw only nodes
          for ( Element e : instancesToBeAnimated ) {
            if ( e instanceof Node ) e.display();
          }
          noLoop();  // Stop the draw loop so the result page maintains
        } 
        
        // If the destination is not reaches
        else {
          showTextOnScreen( "No available paths to the destination" );  // show relevant statements when the destination is not reachable
        }
      }
    }
    
    // if the code is not runnable ( the node info user entered is not valid )
    else{ 
      showTextOnScreen( "There are no such nodes. Please check the spelling or spacing." );  // show relevant statements when the destination does not exist
    }
  }
  
  
}
