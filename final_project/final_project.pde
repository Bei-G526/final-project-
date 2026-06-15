// final project
// 2 player game
//doge ball 

//mode framework
int mode;
final int INTRO =  1;
final int GAME = 2;
final int PAUSE = 3;
final int GAMEOVER = 4; 

float leftx, lefty, leftd, rightx, righty, rightd; 
//float ballx, bally, balld; 
float vx,vy;
boolean AI; 

int leftscore, rightscore ; 
boolean akey, dkey, leftkey, rightkey;

int n = 10; 
float [] ballx = new float [n];
float [] bally = new float [n];
float [] speed = new float [n];


void setup () {
  size (800,800);
  mode = INTRO; 
  
  //initialize paddles
  leftx = 200; 
  lefty = height; 
  leftd = 100; 
  
  rightx = 600; 
  righty = height; 
  rightd = 100; 
  
  ballx = width/2;
  bally = height/2;
  balld = 30; 
  vx=random(-3,3); 
  vy=random(-3,3);
  
  //initialize score 
  rightscore = leftscore = 0; 
  
  // initialize keyboards 
  akey = dkey = leftkey = rightkey = false;
  
}

void draw () {
   if (mode == INTRO) {
    intro ();
  } else if (mode == GAME) {
    game ();
  } else if (mode == PAUSE) {
    pause ();
  } else if (mode == GAMEOVER) {
    gameover();
  } else {
    println("Mode error:" + mode);
  }
}
  
