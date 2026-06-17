void pause () {
  theme.pause();
 background(255);
 fill(255,0,0);
 textSize(200);
 text("PAUSE",120, 460);
}

void pauseClicks() {
  mode = GAME;
  theme.play();
}
