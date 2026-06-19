void gameover () {
  background (255);
  theme.pause();
  failure.pause();
  success.play();
  textSize(100);
  fill(0,255,0);
  if (rightscore == 3) {
  text("RIGHT", 80, 350);
  text("WINS", 150, 550);
  }
  fill(255,0,0);
  if (leftscore == 3) {
    text ("LEFT" , 160, 350);
    text("WINS",160,550);
  }
}

void gameoverClicks () {
   mode=INTRO;
  theme.rewind();
  reset();
  mode=INTRO;
}
