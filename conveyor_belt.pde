int z1 = 0;
int z2 = 0;
int x = 250;
void setup() {
  size(500,500);
  rectMode(CENTER);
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



