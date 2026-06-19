// final project
// 2 player game
//doge ball 
import ddf.minim.*;
import ddf.minim.analysis.*;
import ddf.minim.effects.*;
import ddf.minim.signals.*;
import ddf.minim.spi.*;
import ddf.minim.ugens.*;

// sound variables
Minim minim;
AudioPlayer theme, success, failure;

//mode framework
int mode;
final int INTRO =  1;
final int GAME = 2;
final int PAUSE = 3;
final int GAMEOVER = 4; 

float leftx, lefty, leftd, rightx, righty, rightd; 
float vx,vy;

int leftscore, rightscore ; 
boolean akey, dkey, leftkey, rightkey;

int n ; 
//float ballx, bally, balld;
float [] ballx;
float [] bally;
float [] speed;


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
    speed [i] = random(3,10);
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
  
  // word font 
  PFont myFont = loadFont("GoudyStout-48.vlw");
  textFont(myFont);

  
    // minim
  minim = new Minim(this);
  theme = minim.loadFile("MUSIC.mp3");
  success = minim.loadFile("SUCCESS.wav");
  failure = minim.loadFile("FAILURE.wav");
  
  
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
  
