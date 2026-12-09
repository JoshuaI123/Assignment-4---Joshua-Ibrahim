//add music and declare sounds
import processing.sound.*;

SoundFile music;
SoundFile horn;




//START and RESTART BUTTON

int start = 1;
float startButtonX = 100;
float startButtonY = 162;

float restartButtonX = 100;
float restartButtonY = 162;


//Create timer
float timerLength = 500;
float timerValue = 0;

//Variable
boolean isShot = false; //determines if you've shot
boolean isReturning = false;//determines if hooks reached mouse click
float hookX, hookY;
float clickLocatX, clickLocatY;

int noiseChange = 0;
int lives = 5;

//initialize Array and Classes

ArrayList<Fish> fishies = new ArrayList<Fish>();
Bomb bomb1;
Bomb bomb2;
Bomb bomb3;



//SETUP

void setup() {
  size(400, 400);
  pixelDensity(2);
  noiseChange += 25;


  //Make Sounds
  //Shanty created by studioste on freesound.org
  //boat horn created by CGeffex on freesound.org
  music = new SoundFile(this, "shanty.wav.wav");
  horn = new SoundFile(this, "boat-horn.wav.wav");

  //Make 3 Bombs
  bomb1 = new Bomb(1);
  bomb2 = new Bomb(2);
  bomb3 = new Bomb(3);//increases the difficulty

  //make a 5 fish ARRAYLIST
  for (int i = 0; i < 10; i = i+1) {

    Fish madeFish = new Fish();


    //checks position of fish between each fish
    for (int check = 0; check < fishies.size(); check = check+1) {

      //checks position of each fish compared to the others

      if (dist(madeFish.position.x, madeFish.position.y, fishies.get(check).position.x, fishies.get(check).position.y) < 45) {

        madeFish.velocity.x = madeFish.velocity.x *-1;
        // if fish are 45 pixels between, switch direction
        madeFish.position.x = madeFish.position.x + 20;
        //move 20 pixels forward
      }//end of if dist
    }//end of check loop

    fishies.add(madeFish);//creates 10 lil fishies
  }//end of i loop
}//end of setup








//DRAW

void draw() {
  background(70, 100, 200);



  //Perlin noise Backdrop
  for (int i = 0; i < 400; i++) {


    //simulate ocean mountains in back
    float x = noise(i * 0.03 + noiseChange) * 100;
    float y = 250 - x;

    stroke(0, 0, 139);
    line(i, y, i, 400);
  }





  //Start Screen game state
  if (start == 1) {
    fill(0);
    rect(0, 0, 400, 400);

    fill(255, 0, 0);
    rect(startButtonX, startButtonY, 200, 80);
    String e = "START GAME";
    String r = "Play Hook & Sinker";
    fill(255);
    textSize(24);
    text(e, 140, 210);
    textSize(45);
    text(r, 25, 75);




    //LOSE GAME STATE screen
  }
  if (start == 3) {
    fill(0);
    rect(0, 0, 400, 400);

    fill(255, 0, 0);
    rect(restartButtonX, restartButtonY, 200, 80);
    String e = "Restart?";
    String r = "This is PRIVATE PROPERTY!";
    fill(255);
    textSize(34);
    text(e, 140, 210);
    textSize(32);
    text(r, 25, 75);
  }


  //WIN GAME STATE

  if (start == 4) {
    //when all fish are shot do this

    fill(0);
    rect(0, 0, 400, 400);

    fill(255, 0, 0);
    rect(restartButtonX, restartButtonY, 200, 80);
    String e = "Play Again";
    String r = "YOU TAKE ALL ME FISHIES";
    fill(255);
    textSize(34);
    text(e, 140, 210);
    textSize(28);
    text(r, 25, 75);

    //dead fish
    fill(255, 215, 0);
    triangle(150, 275, 150, 325, 200, 300);
    ellipse(210, 300, 75, 40);
    fill(0);
    line(220, 290, 230, 310);
    line(220, 310, 230, 290);
  }



  //PLAYING GAME STATE
  if (start == 2) {
    //when start or play again is clicked  do this

    //Draw the boat
    noStroke();
    fill(200);
    rect(175, 30, 30, 45);
    fill(255, 100, 100);
    ellipse(200, 10, 700, 75);

    //Draw hook
    stroke(10);
    line(190, 78, hookX+190, hookY+78);
    fill(200);
    triangle(hookX + 180, hookY+75, hookX+190, hookY+90, hookX+200, hookY+75);


    //display text of goal and lives
    String s = "Shoot all the fish.";
    String l = "Lives :";
    fill(0);
    textSize(18);
    text(s, 140, 20);
    text(l, 325, 20);
    textSize(20);
    text(lives, 376, 20);

    //HOOK SHOOTING

    if (isShot == true) {// shoots the hook towards the clicked mouse position
      if (hookX + 190 < clickLocatX) {
        hookX = hookX + 2;// X speed of the hook
      } else if (hookX + 190 > clickLocatX) {
        hookX = hookX - 2;
      }
      if (hookY + 78 < clickLocatY) {
        hookY = hookY + 3;// Y speed of hook
      } else if (hookY + 78 > clickLocatY) {
        hookY = hookY - 3;
      }


      //sets shooting to returning mode when it reaches 3 pixels near it
      if (abs((hookX + 190) - clickLocatX) < 3 && abs((hookY+78) - clickLocatY) < 3 ) {
        isShot = false;
        isReturning = true;
      }
    }//end of isShot if

    // HOOK RETURNING
    if (isReturning == true) {

      if (hookX  > 0) {//makes the hook return back to its og placement
        hookX = hookX - 2;
      }
      if (hookY  > 0) {
        hookY = hookY - 3;
      }
      if (hookX < 0) {
        hookX = hookX + 2;
      }
      if (hookY < 0) {
        hookY = hookY + 3;
      }
    }// end of return if

    //sets return and waits for next click to change to shooting
    if (abs(hookX) < 3 && abs(hookY) < 3 ) {
      hookX = 0;
      hookY = 0;
      isReturning = false;
    }//end of if



    //first bomb
    bomb1.moveBomb();
    bomb1.displayBomb();

    //second bomb
    bomb2.moveBomb();
    bomb2.displayBomb();

    //third bomb
    timerValue += 1;
    if (timerValue >= timerLength) {
      bomb3.moveBomb();
      bomb3.displayBomb();
    }
    if (timerValue == timerLength) {
      horn.play();
    }




    //Add background music
    if (!music.isPlaying()) {//stops music overlap
      music.play();
    }//end of if


    //draw the Arraylist of fishies

    for (int i = 0; i < fishies.size(); i = i+1) {//


      Fish myFishies = fishies.get(i);

      myFishies.moveFish();
      myFishies.displayFish();

      //Hit detection of fish to hook
      if (dist(hookX + 190, hookY + 78, fishies.get(i).position.x, fishies.get(i).position.y) < 15) {

        fishies.remove(i);
        isShot = false;
        isReturning = true;
      }//end of fish hit check
    }//end of for loop





    //Hit detection for all bombs
    if (dist(hookX + 190, hookY + 78, bomb1.position.x, bomb1.position.y) < 15) {

      lives = lives - 1;
      isShot = false;
      isReturning = true;
      hookX = 0;
      hookY = 0;
    }//end of bomb1 hit check

    if (dist(hookX + 190, hookY + 78, bomb2.position.x, bomb2.position.y) < 15) {

      lives = lives - 1;
      isShot = false;
      isReturning = true;
      hookX = 0;
      hookY = 0;
    }//end of bomb2 hit check

    if (timerValue >= timerLength) {//stops you from hitting invisible bomb

      if (dist(hookX + 190, hookY + 78, bomb3.position.x, bomb3.position.y) < 20) {

        lives = lives - 1;
        isShot = false;
        isReturning = true;
        hookX = 0;
        hookY = 0;
      }//end of bomb3 hit check
    }//end of start if
  }
  //takes to end screen when you lose
  if (lives <= 0) {
    start = 3;
  }


  //checks if all fish are alive
  //brings to win screen
  if (fishies.size() == 0) {
    start = 4;
  }
}//end of draw






void mousePressed() {

  if (start == 2) {

    //doesn't allow you to do anything when hook is moving
    if (!isShot && !isReturning) {
      clickLocatX = mouseX;
      clickLocatY = mouseY;
      isShot = true;
    }
  }



  //starts the game and creates everything
  if (start == 1) {
    if (dist(mouseX, mouseY, startButtonX, startButtonY) < 100 ) {
      start = 2;
    }
  }




  if (start == 3 || start == 4) {//if game is lost or is won do this

    //restarts the game and objects and brings you to gameplay screen
    if (dist(mouseX, mouseY, restartButtonX, restartButtonY) < 100 ) {
      start = 2;
      lives = 5;
      timerValue = 0;
      fishies.clear();
      hookX = 0;
      hookY = 0;

      for (int i = 0; i < 10; i = i+1) {

        Fish madeFish = new Fish();

        fishies.add(madeFish);
      }//end of for

      bomb1 = new Bomb(1);
      bomb2 = new Bomb(2);
      bomb3 = new Bomb(3);
    }//end of end dist if
  }//end of start == 3
}//end of mouse press
