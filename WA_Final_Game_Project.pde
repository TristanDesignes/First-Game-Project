// import  our library so the whole library is accessible
import processing.sound.*;
// declaring sound var
SoundFile backgroundMusic;
SoundFile bossFightMusic;
// jump sound effect
SoundFile jumpSound;


//state var
int state = 0;
/////////////////////////////////////////////////////////////////////////////////////////////
// player var
Player player;
////////////////////////////////////////////////////////////////////////////////////////////
// button vars
Button button1;
Button button2;
Button button3;
////////////////////////////////////////////////////////////////////////////////////////////
// boss vars
Boss boss;
////////////////////////////////////////////////////////////////////////////////////////////
// stage vars
int floorX;
int floorY;
int floorW = 2000;
int floorH = 200;
int topOfFloor;

int leftWallX;
int leftWallY;
int leftWallW;
int leftWallH;

int leftWallTop;
int leftWallBottom;
int leftWallLeft;
int leftWallRight;

int rightWallX;
int rightWallY;
int rightWallW;
int rightWallH;

int rightWallTop;
int rightWallBottom;
int rightWallLeft;
int rightWallRight;


////////////////////////////////////////////////////////////////////////////////////////////
//settings/setup
void setup() {
  size(1400, 800);
  rectMode(CENTER);
  textAlign(CENTER);

  noStroke();
  // initializing sound var
  backgroundMusic = new SoundFile(this, "Astley_Special.wav");
  bossFightMusic = new SoundFile(this, "lock_in.wav");
  jumpSound = new SoundFile(this, "Player_Jump_Sound.wav");

  // initizlize floor vars
  floorX = width/2;
  floorY = height;
  topOfFloor = floorY - floorH/2;
  // initialize wall vars
  leftWallX = 0;
  leftWallY = height/2;
  leftWallW = 100;
  leftWallH = height;

  leftWallTop = leftWallY - leftWallH/2;
  leftWallBottom = leftWallY + leftWallH/2;
  leftWallLeft = leftWallX - leftWallW/2;
  leftWallRight = leftWallX + leftWallW/2;

  rightWallX = width;
  rightWallY = height/4;
  rightWallW = 100;
  rightWallH = 600;

  rightWallTop = rightWallY - rightWallH/2;
  rightWallBottom = rightWallY + rightWallH/2;
  rightWallLeft = rightWallX - rightWallW/2;
  rightWallRight = rightWallX + rightWallW/2;
  // initialize new objects
  player = new Player(500, topOfFloor - 50, 50, 100);
  button1 = new Button(width/4, height/2, 100, color(#FA0808));
  button2 = new Button(width/2, height/2, 100, color(#FA0808));
  button3 = new Button(width/2 + width/4, height/2, 100, color(#FA0808));
  boss = new Boss(width/2 + width/4, topOfFloor - 150, 200, 300);
}
///////////////////////////////////////////////////////////////////////////////////////////////
void draw() {
  background(20);
  fill(255);
  // shop background music loop
  if (!backgroundMusic.isPlaying() && state == 0) {
    backgroundMusic.play();
    backgroundMusic.amp(0.5);
  }

  if (!bossFightMusic.isPlaying() && state == 1) {
    bossFightMusic.play();
    bossFightMusic.amp(1);
  }
  if (state == 0) {
    bossFightMusic.stop();
  }
  // player functions

  player.render();
  player.drawHealthBar();
  player.move();
  player.jump();
  player.falling();
  player.topOfJump();
  player.directions();

  if (player.potionAmount <= 0) {
    player.isPotionEmpty = true;
  }
  if (player.isPotionEmpty == true) {
    fill(20);
    circle(player.potionX, player.potionY, player.potionD);
  }

  if (player.health <= 0) {
    state = 0;
    player.health = player.maxHealth;
    player.potionAmount = player.maxPotionAmount;
    button1.visible = true;
    button2.visible = true;
    button3.visible = true;
  }

  if (player.startFrames == true) {
    player.frame++;
  }
  if (player.frame >= player.attackCooldown) {
    player.frame = 0;
    player.startFrames = false;
    player.canAttack = true;
  }

  if (boss.y == (topOfFloor - 150)) {
    boss.isGrounded = true;
  } else {
    boss.isGrounded = false;
  }

  println(boss.isGrounded);
  //////////////////////////////////////////////////////////////////////////////////////////
  //finite state machine code
  switch (state) {
    // the case switches when walking out of the right of the screen in the shop
  case 0:
    boss.health = boss.healthBar1;

    leftWallX = 0;
    leftWallY = height/2;
    leftWallW = 100;
    leftWallH = height;

    rightWallX = width;
    rightWallY = height/4;
    rightWallW = 100;
    rightWallH = 600;

    rightWallTop = rightWallY - rightWallH/2;
    rightWallBottom = rightWallY + rightWallH/2;
    rightWallLeft = rightWallX - rightWallW/2;
    rightWallRight = rightWallX + rightWallW/2;

    fill(100);
    rect(floorX, floorY, floorW, floorH);
    rect(leftWallX, leftWallY, leftWallW, leftWallH);
    rect(rightWallX, rightWallY, rightWallW, rightWallH);

    player.healingPotionRender();
    // button function for the shop

    // increasing max health always available in the shop
    if (button1.visible == true) {
      button1.render();
      fill(0);
      textSize(20);
      text("Health up!", button1.x, button1.y);
      if (button1.pressed == true) {
        println("Health increased!");
        player.maxHealth++;
        player.health++;
        button1.visible = false;
      }
      button1.isPressed();
    }
    if (button2.visible == true) {
      button2.render();
      fill(0);
      textSize(20);
      text("Damage 2+", button2.x, button2.y);
      if (button2.pressed == true) {
        println("Damage increased!");
        player.meleeDamage += 2;
        button2.visible = false;
      }
      button2.isPressed();
    }
    if (button3.visible == true) {
      button3.render();
      fill(0);
      textSize(13);
      text("Potion Amount 1+", button3.x, button3.y);
      if (button3.pressed == true) {
        println("Healing potions increased!");
        player.maxPotionAmount++;
        player.potionAmount++;
        button3.visible = false;
      }
      button3.isPressed();
    }
    if (player.top <= rightWallBottom &&
      player.bottom >= rightWallTop &&
      player.right > rightWallLeft &&
      player.left <= rightWallLeft) {
      player.isMovingRight = false;
      player.x = rightWallLeft - player.w/2;
    }
    if (player.top <= leftWallBottom &&
      player.bottom >= leftWallTop &&
      player.right >= leftWallRight &&
      player.left < leftWallRight) {
      player.isMovingLeft = false;
      player.x = leftWallRight + player.w/2;
    }
    break;
    // the boss arena
  case 1:
    backgroundMusic.stop();



    leftWallY = height/4;
    leftWallH = 600;
    rightWallY = height/2;
    rightWallH = height;
    fill(100);

    rect(floorX, floorY, floorW, floorH);
    rect(leftWallX, leftWallY, leftWallW, leftWallH);
    rect(rightWallX, rightWallY, rightWallW, rightWallH);
    fill(color(0, 255, 0));

    button1.pressed = false;
    button2.pressed = false;
    button3.pressed = false;


    boss.render();
    boss.move();
    boss.hurtbox();
    boss.attack();
    boss.healthBar(boss.healthBar1);

    player.healingPotionRender();
    if (boss.health <= 0) {
      state = 2;
    }
    //arena hitboxes
    rightWallTop = rightWallY - rightWallH/2;
    rightWallBottom = rightWallY + rightWallH/2;
    rightWallLeft = rightWallX - rightWallW/2;
    rightWallRight = rightWallX + rightWallW/2;

    if (player.top <= rightWallBottom &&
      player.bottom >= rightWallTop &&
      player.right > rightWallLeft &&
      player.left <= rightWallLeft) {
      player.isMovingRight = false;
      player.x = rightWallLeft - player.w/2;
    }
    if (player.top <= leftWallBottom &&
      player.bottom >= leftWallTop &&
      player.right >= leftWallRight &&
      player.left < leftWallRight) {
      player.isMovingLeft = false;
      player.x = leftWallRight + player.w/2;
    }
    break;

    case 2:
    background(1);
    textSize(50);
    text("You WIN!", width/2, height/2);
    player.canAttack = false;
    break;
    
  default:
    println("Error");
    break;
  }
  // if statement to change states by walking out of the shop
  if (player.x >= width) {
    state++;
    player.x = 0;
  }
}
// player movement
void keyPressed() {
  if (key == 'a') {
    player.isMovingLeft = true;
  }
  if (key == 'd') {
    player.isMovingRight = true;
  }
  if (key == ' ' && player.isFalling == false) {
    player.isJumping = true;
    jumpSound.play(1, 0, 0.1);
  }
  // player attack
  player.attack();
  if (player.health < player.maxHealth &&
    (key == 'r' || key == 'R') &&
    player.potionAmount > 0) {
    player.health++;
    player.potionAmount--;
  }
}
// player movement
void keyReleased() {
  if (key == 'a') {
    player.isMovingLeft = false;
  }
  if (key == 'd') {
    player.isMovingRight = false;
  }
}
