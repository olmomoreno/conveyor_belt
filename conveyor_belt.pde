/*****************************************************************
**  SCENE: This scene design consist of 3 interactive elements, **
**  it displays a conveyor belt with a "box" on it. The con-    **
**  can be controlled from the buttons and switch.**
*****************************************************************/

//Images
PImage rocketIcon;
PImage sensorIcon;
PImage leftIcon;
PImage rightIcon;

// Sketch's fonts
PFont robotoRegular12;
PFont robotoRegular16;
PFont robotoRegular20;
PFont robotoRegular24;
PFont robotoRegular50;

// Color definitions
color green1 = color(29,185,84); 
color green2 = color(35, 124, 102); 
color gray1 = color(33, 33, 33);
color gray2 = color(83, 83, 83);
color white = color(255);
color black = color(0);

// Variable definitions
int sliderButtonX = 32;
boolean direction = true;
boolean overSlider = false;
boolean locked = false;
boolean lockMouseY = false;
int zoomValue = 1;
int previousMouseY = 0;

int itemX = 375;


int z1 = 0;
int z2 = 0;
int x = 250;

void setup() {

   // Processing window size
  size(600, 400);

  // Loads image
  rocketIcon = loadImage("images/rocket_launch_24dp_FFFFFF.png");
  sensorIcon = loadImage("images/motion-sensor.png"); // Move icons created by Freepik - Flaticon / https://www.flaticon.com/free-icons/move
  leftIcon = loadImage("images/arrow_back_ios_48dp_FFFFFF_FILL0_wght400_GRAD0_opsz48.png");
  rightIcon = loadImage("images/arrow_forward_ios_48dp_FFFFFF_FILL0_wght400_GRAD0_opsz48.png");
  
  // Creates font
  robotoRegular12 = createFont("fonts/Roboto-Regular.ttf", 12);
  robotoRegular16 = createFont("fonts/Roboto-Regular.ttf", 16);
  robotoRegular20 = createFont("fonts/Roboto-Regular.ttf", 20);
  robotoRegular24 = createFont("fonts/Roboto-Regular.ttf", 24);
  robotoRegular50 = createFont("fonts/Roboto-Regular.ttf", 50);
}

void draw() {

  background(black);

  // Paddings (units -> px)
  int padding28 = 28;
  int statusBarHeight = 24;
  int topAppBarHeight = 45;
  int margin = 16;

  // Font size
  int fontSize12 = 12;
  int fontSize16 = 16;
  int fontSize20 = 20;
  int fontSize24 = 24;
  int fontSize50 = 50;

  // Draws card/working area separation line
  int cardAreaWidth = 200;
  strokeWeight(1);
  stroke(white);
  line(cardAreaWidth, 0, cardAreaWidth, height);

  // Draws card/working area background
  noStroke();
  fill(black);
  rect(0, 0, cardAreaWidth, height);

  // Draws Top App Bar
  fill(gray1);
  rect(0, statusBarHeight, cardAreaWidth, topAppBarHeight);

  // Draws card
  int cardWidth = cardAreaWidth - (margin * 2);
  int roundCorners = 25;
  fill(gray2);
  rect(margin, statusBarHeight + topAppBarHeight + margin, cardWidth, height - statusBarHeight - topAppBarHeight - (margin * 2), roundCorners);

  // Draws status bar image
  int iconSize = 16;
  int iconOffset = 4;
  image(rocketIcon, cardAreaWidth - margin - iconSize, iconOffset, iconSize, iconSize);

  // Writes clock time
  int m = minute();  // Values from 0 - 59
  int h = hour();    // Values from 0 - 23
  int textOffsetHeight = 6;
  String time = nf(h, 2) + ":" + nf(m, 2);
  fill(white);
  textFont(robotoRegular16, fontSize16);
  text(time, margin, statusBarHeight - textOffsetHeight);

  // Writes Top App Bar text
  textOffsetHeight = 15;
  String proLab = "Processing Lab";
  textFont(robotoRegular24, fontSize24);
  text(proLab, margin, statusBarHeight + topAppBarHeight - textOffsetHeight);

  // Writes card title
  String cardTitle = "Conveyor belt";
  textFont(robotoRegular20, fontSize20);
  text(cardTitle, margin * 2, statusBarHeight + topAppBarHeight + margin + padding28);

  // Writes card subtitle
  String cardSubTitle = "Automatic direction ";
  textFont(robotoRegular12, fontSize12);
  text(cardSubTitle, margin * 2, statusBarHeight + topAppBarHeight + margin + (padding28 * 2));

  // Writes card number variable
  textFont(robotoRegular50, fontSize50);
  text(zoomValue, margin * 2, statusBarHeight + topAppBarHeight + margin + (padding28 * 5));

  // Writes card number variable subtitle
  String cardNumVArSub = "Conveyor control";
  textFont(robotoRegular12, fontSize12);
  text(cardNumVArSub, margin * 2, statusBarHeight + topAppBarHeight + margin + (padding28 * 6));

  // Draws conveyor belt
  int convBeltX = 250;
  int convBeltY = 150;
  int convBeltW = 300;
  int convBeltH = 100;
  int convBeltCorners = 5;
  noStroke();
  fill(white);
  rect(convBeltX, convBeltY, convBeltW, convBeltH, convBeltCorners);

  // Draws conveyor belt item
  int itemY = 175;
  int itemSize = 50;
  fill(green1);
  stroke(black);
  rect(itemX, itemY, itemSize, itemSize, convBeltCorners);

  // Display sensors icons
  int sensorX = 250;
  int sensorY = 252;
  int sensorSize = 50;

  for(int i = 0; i <= 1; i++){
    image(sensorIcon, sensorX, sensorY, sensorSize,sensorSize);
    sensorX += convBeltW - sensorSize;
  }

  sensorX = 250;
  sensorY = 365;

  for(int i = 0; i <= 1; i++){
    pushMatrix();
    translate(0, sensorIcon.height); // Move to bottom edge
    scale(1, -1);             // Flip vertically
    image(sensorIcon, sensorX, sensorY, sensorSize, sensorSize);
    popMatrix();
    sensorX += convBeltW - sensorSize;
  }
  
  // Layout (ERASE)
  // stroke(white);
  // line(200, 0, 600, 400);
  // line(600, 0, 200, 400);
  // line(400, 0, 400, 400);
  // line(200, 200, 600, 200);
  // line(250, 0, 250, 400);
}

void mousePressed() {
  if((mouseX>100)&&(mouseX<200)) {
    if((mouseY>250)&&(mouseY<350)) {
      if(z1==0) {
        z1=1;
      }
      else {
        z1=0;
      }
    }
  }

  if((mouseX>300)&&(mouseX<400)) {
    if((mouseY>250)&&(mouseY<350)) {
      if(z2==0) {
        z2=1;
      }
      else {
        z2=0;
      }
    }
  }
}



