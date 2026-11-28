class Bomb {

  PVector position, velocity;

  int lane = int(random(1, 4));//creates 3 lanes for the Bomb that are exact numbers


  Bomb() {//Bomb constructor
    position = new PVector();//vector for position
    velocity = new PVector();//vector for speed
    println(lane);
    //Bomb spawning lanes
    if (lane == 1) {//create the three possible Bomb spawns and speed
      position.y = 225;
       position.x = random(50,300);
      velocity.x = 1;
    }
    if (lane == 2) {//lane 2
      position.y = 300;
      position.x = random(50,300);
      velocity.x = 1;
    }
    if (lane == 3) {//lane 3
      position.y = 375;
       position.x = random(50,300);
      velocity.x = 1;
    }
  }//end of lane if

  void moveBomb() {//makes the Bomb swim around

    position.x = position.x + velocity.x;// add speed

    if (position.x >= 380 || position.x <= 20 ) {
      velocity.x = velocity.x * -1;//bounce off certain area not window
    }
  }// end of move Bomb

  void displayBomb() {

    if (velocity.x < 0) {//checks what direction Bomb is moving
      //change sprite when swimming right
 
    } else {//changes sprite when swimming left

   
    }//end of else and if
  }// end of display Bomb
}// end of Bomb class
