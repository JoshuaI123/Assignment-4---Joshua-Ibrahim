class Bomb {

  PVector position, velocity;

  int lane = int(random(1, 4));//creates 3 lanes for the Bomb that are exact numbers

  int size;

  Bomb() {//Bomb constructor
    position = new PVector();//vector for position
    velocity = new PVector();//vector for speed
    println(lane);
    //Bomb spawning lanes
    if (lane == 1) {//create the three possible Bomb spawns and speed
      position.y = 225;
       position.x = random(50,300);
      velocity.x = 1;
      size = 30;
    }
    if (lane == 2) {//lane 2
      position.y = 300;
      position.x = random(50,300);
      velocity.x = 1;
      size = 30;
    }
    if (lane == 3) {//lane 3
      position.y = 375;
       position.x = random(50,300);
      velocity.x = 1;
      size = 50;
    }
  }//end of lane if

  void moveBomb() {//makes the Bomb swim around

    position.x = position.x + velocity.x;// add speed

    if (position.x >= 380 || position.x <= 20 ) {
      velocity.x = velocity.x * -1;//bounce off certain area not window
    }
  }// end of move Bomb

  void displayBomb() {
//Draw The bombs

fill(50);
ellipse(position.x,position.y,size,size);
fill(150);

quad(180,205, 182,208, 216,185, 211,185);
quad(180,185,182,185,212,215,210,215);

  }// end of display Bomb
}// end of Bomb class
