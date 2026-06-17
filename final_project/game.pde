void game () {
  background(0);
  
  fill(128,15,250);
  textSize(40);
  text("leftscore:" + leftscore, 50,730);
  text("rightscore:" + rightscore, 540,730);
  
  //ball 
  for (int i = 0; i<n; i++){
   circle(ballx[i],bally[i],20);
    bally[i] = bally[i] + speed [i];
    
    if (bally[i] > height){
      ballx[i] = random(width);
      bally[i] = 0;
    }
    
    if (dist(ballx[i] , bally[i],rightx,righty)<50){
      leftscore++;
      ballx[i] = random(width);
      bally[i] = 0;
       failure.rewind();
    failure.play();
      if (leftscore == 3) mode = GAMEOVER;
    
    }
    if (dist(ballx[i] , bally [i], leftx,lefty)<50){
      rightscore++;
      ballx[i] = random(width);
      bally[i] = 0;
       failure.rewind();
    failure.play();
      if (rightscore == 3) mode = GAMEOVER;

    }
  }
    
  
  //draw paddles 
  fill(255,0,0);
  circle (leftx,lefty,leftd);
  fill(0,255,0); 
  circle (rightx,righty,rightd);
  
  //draw ball 
 // fill(219,194,168); 
  //circle(ballx,bally,balld);
  //move paddles
  if (akey == true) leftx = leftx - 5; 
  if (dkey == true) leftx = leftx+5; 
  
 // if (AI == false) {
    if (leftkey == true) rightx = rightx -5;
    if (rightkey == true) rightx = rightx+5; 
 // }// else {
    //if (ballx > 400) {
     // if (bally>righty) righty = righty+5;
     // if (bally<righty) righty=righty-5;
    //}
 //}
}

void gameClicks() {
 mode = PAUSE; 
}
