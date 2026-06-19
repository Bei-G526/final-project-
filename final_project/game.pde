void game () {
  background(211,201,255);
  
  fill(128,15,250);
  textSize(20);
  text("leftscore:" + leftscore, 60,710);
  text("rightscore:" + rightscore, 475,710);
  
  //draw ball 
  int i = 0; 
 while (i<n) {
   manageBall(i);
   i++;
 }
    
  //  if (dist(ballx[i] , bally[i],rightx,righty)<50){
    //  leftscore++;
    //  ballx[i] = random(width);
    //  bally[i] = 0;
     //  failure.rewind();
    //failure.play();
     // if (leftscore == 3) mode = GAMEOVER;
    
  //  }
    //if (dist(ballx[i] , bally [i], leftx,lefty)<50){
     // rightscore++;
     // ballx[i] = random(width);
      //bally[i] = 0;
      // failure.rewind();
    //failure.play();
     // if (rightscore == 3) mode = GAMEOVER;

   // }
  
    
  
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

void manageBall(int i) {
  fill(255);
  circle(ballx[i] , bally[i], 20);
  
  //move ball 
  bally[i] = bally [i] + speed [i];
  
  //ball reaches bottom 
  if (bally[i] > height) {
    ballx[i] = random (width);
    bally[i] = 0;
  }
  
  // left player hit 
  if (dist(ballx[i] , bally[i],rightx,righty)<50){
      leftscore++;
     ballx[i] = random(width);
     bally[i] = 0;
     failure.rewind();
   failure.play();
     if (leftscore == 3) mode = GAMEOVER;
   }
   // keep left player on screen 
   if (leftx <leftd/2) leftx = leftd/2 ; 
   if (leftx > width - leftd/2) leftx = width - leftd/2;
   
   //right player hit
    if (dist(ballx[i] , bally [i], leftx,lefty)<50){
      rightscore++;
     ballx[i] = random(width);
      bally[i] = 0;
      failure.rewind();
    failure.play();
      if (rightscore == 3) mode = GAMEOVER;
    }
    // keep right player on screen
    if (rightx<rightd/2) rightx = rightd/2;
    if(rightx>width - rightd/2) rightx = width - rightd/2;
}

  

void gameClicks() {
 mode = PAUSE; 
}
