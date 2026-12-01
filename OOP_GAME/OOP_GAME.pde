 //Create timer
float timerLength = 500;
float timerValue = 0;

//add music and declare sounds
import processing.sound.*;

//declare horn and background music
//SoundFile bMusic;
//SoundFile horn;

//initialize Array and Classes

ArrayList<Fish> fishies = new ArrayList<Fish>();
Bomb bomb1;
Bomb bomb2;
Bomb bomb3;

int lives = 3;
//SETUP

void setup() {
  size(400, 400);

  pixelDensity(2);
  
  //add text
  

  
 //Make Sounds
//bMusic = new SoundFile(this, "shanty.wav");
//horn = new SoundFile(this, "boat-horn.wav");  
  
  //Make 3 Bombs
 bomb1 = new Bomb(1);
 bomb2 = new Bomb(2);
 bomb3 = new Bomb(3);//increases the difficulty
   
  //make a 5 fish ARRAYLIST
  for (int i = 0; i < 6; i = i+1) {

    Fish madeFish = new Fish();

    for (int check = 0; check < fishies.size(); check = check+1) {//checks position of fish between each fish

      //checks position of each fish compared to the others
      
      if (dist(madeFish.position.x, madeFish.position.y, fishies.get(check).position.x, fishies.get(check).position.y) < 40) {
        
        madeFish.velocity.x = madeFish.velocity.x *-1;// if fish are 40 pixels between, switch direction
        madeFish.position.x = madeFish.position.x + 20;//and move 20 pixels forward
        
      }//end of if dist
      

      
    }//end of check loop
          fishies.add(madeFish);//creates 5 lil fishies
  }//end of i loop
}//end of setup

//DRAW

void draw() {
  background(70, 100, 200);
  //Draws the boat
  noStroke();
  fill(200);
  rect(190, 30, 20, 30);
  fill(255, 100, 100);
  ellipse(200, 0, 200, 75);
  fill(0);
  
  //display text of goal and lives
   String s = "Shoot all the fish.";
   String l = "Lives :";
   textSize(16);
    text(s, 140,20);
    text(l, 325,20);
       textSize(20);
    text(lives, 376,20);
  
  //Add background music
/*  if(!bMusic.isPlaying()){
  bMusic.play();
}//end of if
*/
// Move and Display bombs
//first bomb;

bomb1.moveBomb();
bomb1.displayBomb();

//second bomb
bomb2.moveBomb();
bomb2.displayBomb();

//third bomb  
timerValue += 1;
if(timerValue >= timerLength){
  bomb3.moveBomb();
  bomb3.displayBomb();
 // horn.play();
  }



  //draw the Arraylist of fishies

  for (int i = 0; i < fishies.size(); i = i+1) {//


    Fish myFishies = fishies.get(i);

    myFishies.moveFish();
    myFishies.displayFish();
  }//end of for loop
}//end of draw
