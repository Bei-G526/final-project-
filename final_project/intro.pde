void intro () {
  theme.play();
  
  background (201,228,255);
  fill(255);
  tactileRect (275,450,250,125);
  rect(275,450,250,125);
  textSize(57);
  fill(0);
  text ("DODGE BALL", 60,330);
  textSize(34);
  text("START",295,525);
}

void introClicks() {
  if (mouseX>275 && mouseX<525 && mouseY>450 && mouseY<575){
    mode = GAME;
  }
}

void tactileRect(int x, int y, int w, int h) {
  if (mouseX>x && mouseX<x+w && mouseY>y && mouseY<y+h){
    stroke(255,0,0);
  } else{
    stroke (0);
  }
}
