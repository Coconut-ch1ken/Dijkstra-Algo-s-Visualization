// Display instructions
void showInstructions() {
  fill(255); // Set the background color for instructions (white)
  stroke(0); // Black border
  rect(50, 50, width - 100, height - 100, 10); // Rounded rectangle

  fill(0); // Text color (black)
  
  textSize(30);
  textAlign(CENTER, TOP);
  String firstOfAll = "This is an algorithm that visualizes the Dijkstra's algorithm coded in a recursive way.";
  text( firstOfAll, width/2, 10 ); // Display the introductory text

  textSize(25);
  textAlign(LEFT, TOP);

  String instructions = "Instructions:\n"
    + "0. Click on the icon in the GUI panel to turn instructions on/off.\n"
    + "1. Left-click on a blank space to add a new node.\n"
    + "2. Left-click on a node to select this node.\n"
    + "3. Select two nodes to form an edge, from the first one you selected, pointing to the second node you selected.\n"
    + "4. Right-click on a node after selecting it to delete it.\n"
    + "5. Drag nodes to reposition them.\n"
    + "6. To delete an edge, first enter the two nodes that it's currently connecting (entering requirements shown below), then click the 'Delete Edge' button.\n"
    + "7. When the animation is done, click the 'Back To Edit Mode' button to go back to edit mode.\n\n"
    + "For the GUI Window:\n"
    + "1. Use the text fields to specify the starting and ending nodes. By default the starting node is n1 and the ending node is n7.\n"
    + "- Node names must match the format (e.g., 'n1'), and the default is set for every run.\n"
    + "2. Use the slider to control the animation speed, and the max speed is 20 frames per second.\n\n"
    + "Notes:\n"
    + "- ***IMPORTANT!*** Changing starting and ending node MUST BE EDITED in EDIT MODE!!! ( where you can freely drag nodes ).\n"
    + "- Edge weights are calculated based on the distance between nodes.\n"
    + "- Instructions are not available when displaying the result of the algorithm.\n\n"
    + "While Animating:\n";

  text(instructions, 60, 60, width - 120, height - 120); // Display the instructions with text wrapping

  float x = 80;               // Start position for the keys
  float y = height - 190;     // Bottom-left corner area
  float horizontalSpacing = 800;
  float verticalSpacing = 50; // Spacing between keys
  float diameter = 30;        // Diameter of circles

  textAlign(LEFT, CENTER);

  // Node colors
  fill(255, 255, 0);               // Yellow (visited)
  ellipse(x, y, diameter, diameter); // Draw the node
  fill(0);
  text("A yellow node means that it has been visited", x + 50, y);

  fill(0, 126, 255);                 // Blue (not visited)
  ellipse(x, y + verticalSpacing, diameter, diameter); // Draw the node
  fill(0);
  text("A blue node means that it has not been visited", x + 50, y + verticalSpacing);

  noFill();
  stroke(0);                     // Black border (being processed)
  strokeWeight(2);
  ellipse( x, y + 2 * verticalSpacing, diameter, diameter ); // Draw the node
  fill(0);
  text("A black border around a node means it's now being processed", x + 50, y + 2 * verticalSpacing);

  // Edge colors
  stroke(0);                     // Black edge (not visited)
  line( x + horizontalSpacing, y, x + horizontalSpacing + 40, y ); // Draw the edge
  fill(0);
  text("A black edge means that it has not been visited", x + horizontalSpacing + 50, y);

  stroke(255, 0, 0);             // Red edge (visited)
  line( x + horizontalSpacing, y + verticalSpacing, x + horizontalSpacing + 40, y + verticalSpacing ); // Draw the edge
  fill(0);
  text("A red edge means it has been visited", x + horizontalSpacing + 50, y + verticalSpacing);

  stroke(0, 126, 255);           // Blue edge (being processed)
  line( x + horizontalSpacing, y + 2 * verticalSpacing, x + horizontalSpacing + 40, y + 2 * verticalSpacing ); // Draw the edge
  fill(0);
  text("A blue edge means it's now being processed", x + horizontalSpacing + 50, y + 2 * verticalSpacing );
}

void showTextOnScreen( String s ){
  background(255);               // Clear background
  fill(0);                       // Set text color to black
  textSize(30);                  // Set text size
  textAlign(CENTER, CENTER);     // Center align text
  text( s, width / 2, height / 2 ); // Display message
  noLoop();                      // Stop the draw loop
}
