void reset () {
    //initialize paddles
  leftx = 200; 
  lefty = height; 
  leftd = 100; 
  
  rightx = 600; 
  righty = height; 
  rightd = 100; 
  
  //initialize balls 
  n = 7; 
  ballx = new float [n];
  bally = new float [n];
  speed = new float [n];
  
  
//  for (int i=0 ; i<n ; i++) {
  //  ballx[i] = random(width);
    //bally[i] = random(-500,0);
    //speed[i] = random(3,7);
  //}
  int i = 0;
  while (i<n) {
    ballx[i] = random(width);
    bally[i] = random(-500,0);
    speed [i] = random(3,7);
    i=i+1;
  }

  //ballx = width/2;
  //bally = height/2;
  //balld = 30; 
  //vx=random(-3,3); 
  //vy=random(-3,3);
  
  //initialize score 
  rightscore = leftscore = 0; 
  
  // initialize keyboards 
  akey = dkey = leftkey = rightkey = false;
}
