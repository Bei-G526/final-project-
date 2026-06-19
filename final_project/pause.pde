void pause () {
  theme.pause();
 background(255);
 fill(255,0,0);
 textSize(100);
 text("PAUSE",110, 430);
}

void pauseClicks() {
  mode = GAME;
  theme.play();
}
