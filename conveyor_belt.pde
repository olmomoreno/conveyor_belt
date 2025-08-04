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

int z1 = 0;
int z2 = 0;
int x = 250;

void setup() {

   // Processing window size
  size(600, 400);

  // Loads image
  rocketIcon = loadImage("images/rocket_launch_24dp_FFFFFF.png");
  sensorIcon = loadImage("images/motion-sensor.png");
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

  background(255);

  if((x-25==100)||(x+25==400)){
    z1=0;
    z2=0;
  }
  else{
    z1=z1;
    z2=z2;
  }

  if((z1==1)&&(z2==1)){
    z1=0;
    z2=0;
  }
  else{
    z1=z1;
    z2=z2;
  }

  strokeWeight(3);
  line(100,100,400,100);
  line(100,200,400,200);
  strokeWeight(1);
  if(z1==0) {
    fill(255,0,0);
  }
  else {
    fill(0,255,0);
  }

  rect(150,300,100,100);

  if(z2==0) {
    fill(255,0,0);
  }
  else {
    fill(0,255,0);
  }

  rect(350,300,100,100);
  fill(0);

  if(z1==1){
    x = x - 1;
  }
  else{
    x = x;
  }

  if(z2==1){
    x = x + 1;
  }
  else{
    x = x;
  }

  rect(x,150,50,50);
  fill(0,0,255);
  rect(105,60,10,100);
  rect(395,60,10,100);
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



