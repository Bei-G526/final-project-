void game () {
  background(0);
  
  //draw paddles 
  fill(255,0,0);
  circle (leftx,lefty,leftd);
  fill(0,255,0); 
  circle (rightx,righty,rightd);
  
  //draw ball 
  fill(219,194,168); 
  circle(ballx,bally,balld);
  //move paddles
  if (akey == true) leftx = leftx - 5; 
  if (dkey == true) leftx = leftx+5; 
  
  if (AI == false) {
    if (leftkey == true) rightx = rightx -5;
    if (rightkey == true) rightx = rightx+5; 
  } else {
    if (ballx > 400) {
      if (bally>righty) righty = righty+5;
      if (bally<righty) righty=righty-5;
    }
  }
}

void gameClicks() {
  
}
