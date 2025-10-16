PImage player, enemy1, enemy2, ocean;
PFont font;

float e1x, e1y=0;
float e2x, e2y=0;

int hp = 100;

// game status
int gamePlay = 0; //0:start, 1:gameplay, 2:gameover, 3:gameclear

// time setting
int startTime;
int countdown;

void setup(){
  // font settings
  font = loadFont("RoundedMplus1c-Black-48.vlw");
  textFont(font);
  
  size(800, 450);
  
  player = loadImage("buri.png");
  enemy1 = loadImage("helicoprion.png");
  enemy2 = loadImage("helicoprion2.png");
  ocean = loadImage("ocean.jpeg");
  
  // game start time
  startTime = millis();
  
  // count down timer start
  countdown = millis();

}

void draw_player(){
  // buri picture
  image(player, 0, mouseY-90);
  
  //player center
  float playerCenterX = player.width / 2;
  float playerCenterY = (mouseY - 90) + player.height / 2;
  
  // atari hantei ellipse
  fill(200, 0 , 0);
  ellipse(playerCenterX, playerCenterY, 20, 20);
  
}

void enemy(){
  image(enemy1, e1x, e1y-50 );
  e1x -= 15;
  if(e1x < -300){
    e1y = random(480);
    e1x = 1000;
  }
  
  image(enemy2, e2x, e2y-50 );
  e2x -= 20;
  if(e2x < -300){
    e2y = random(480);
    e2x = 1000;
  }
}

void hit(){
  // player size, location
  float playerCenterX = player.width / 2;
  float playerCenterY = (mouseY - 90) + player.height / 2;
  
  // enemy1 size, location
  float enemy1Left = e1x;
  float enemy1Right = e1x + enemy1.width;
  float enemy1Top = e1y - 50;
  float enemy1Bottom = e1y - 50 + enemy1.height;
  
  // enemy2 size, location
  float enemy2Left = e2x;
  float enemy2Right = e2x + enemy2.width;
  float enemy2Top = e2y - 50;
  float enemy2Bottom = e2y - 50 + enemy2.height;
  
  
  // atari hantei
  if (playerCenterX > enemy1Left && playerCenterX < enemy1Right && playerCenterY > enemy1Top && playerCenterY < enemy1Bottom){
    hp--;
    fill(255, 0, 0, 150);
    rect(0, 0, 800, 450);
  }
  
  if (playerCenterX > enemy2Left && playerCenterX < enemy2Right && playerCenterY > enemy2Top && playerCenterY < enemy2Bottom){
    hp--;
    fill(255, 0, 0, 150);
    rect(0, 0, 800, 450);
  }
  
}

void HP_display(){
  textSize(24);
  fill(255);
  text("HP:"+hp, 500,20);
}

void countdown(){
  int passed = millis() - countdown;
  int seconds = 30 - int(passed / 1000);
  textSize(24);
  fill(255);
  text("Time Left: " + seconds, 100, 20);
}

void startScreen(){
  background(100, 149, 237);
  image(ocean, 0, 0);
  
  // how to play
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(48);
  text("Dodge the Helicoprion!!!\n", width/2, height/2 - 50);
  textSize(24);
  text("How to play: Move the mouse vertically", width/2, height/2 - 30);
  fill(0, 255, 0);
  
  // start button
  fill(0, 0, 255);
  rect(width/2 - 100, height/2 + 50, 200, 75); // 
  fill(255);
  textSize(36);
  text("START", width/2, height/2 + 87.5);
}

void draw(){
  if(gamePlay == 0){
    
    startScreen();
    
  }else if(gamePlay == 1){
    background(100, 149, 237);
    image(ocean, 0, 0);
  
    draw_player();
 
    enemy();
  
    HP_display();
  
    hit();
  
    countdown();
    
    // "hp<=0" ended the game when hp is 1
    if(hp <= -1){
      gamePlay = 2;
    }
    
    if(millis() - startTime >= 30000 && hp > 0){
      gamePlay = 3;
    }
  
  }else if(gamePlay == 2){
    textSize(100);
    fill(255);
    text("Game Over", 400, 200);
    noLoop(); 
  }else if(gamePlay == 3){
    background(0);
    textSize(100);
    fill(255, 255, 0);
    text("Game Clear", 400, 200);
    noLoop(); 
  }
}

void mousePressed() {
  if (gamePlay == 0) {
    // click to start
    gamePlay = 1;
    startTime = millis();
    countdown = millis();
  } else if (gamePlay == 2 || gamePlay == 3) {
    gamePlay = 0;
    hp = 100;
  }
}
