class Bomb {

  PVector position, velocity;
  int lane;
  int size;

  Bomb(int lane) {//Bomb constructor
    position = new PVector();//vector for position
    velocity = new PVector();//vector for speed
    println(lane);
    //Bomb spawning lanes
    if (lane == 2) {//create the lanes that the bombs spawn on
      position.y = 225;
       position.x = random(50,300);
      velocity.x = 0.4;
      size = 25;
    }
    if (lane == 3) {//lane 2
      position.y = 325;
       position.x = random(50,300);
      velocity.x = -0.4;
      size = 40;
    }
    if (lane == 1) {//lane 3
      position.y = 125;
       position.x = random(50,300);
      velocity.x = -0.4;
      size = 20;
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

fill(208, 61, 86);
ellipse(position.x,position.y,size,size);
fill(150);

quad(position.x+20,position.y+15, position.x+15,position.y+10, position.x-20,position.y-15, position.x-15,position.y-10);
quad(position.x-15,position.y-20, position.x-10,position.y-15, position.x+15,position.y+20, position.x+10,position.y+15);

  }// end of display Bomb
}// end of Bomb class
