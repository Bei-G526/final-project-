void gameover () {
  background (255);
  theme.pause();
    success.play();
  textSize(200);
  fill(0,255,0);
  if (rightscore == 3) {
  text("RIGHT", 150, height/2);
  text("WINS", 190, 550);
  }
  fill(255,0,0);
  if (leftscore == 3) {
    text ("LEFT" , 200, height/2);
    text("WINS",190,550);
  }
}

void gameoverClicks () {
   mode=INTRO;
  theme.rewind();
  reset();
  mode=INTRO;
}
