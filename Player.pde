class Player {
  ////////////////////////////////////////////////////////////////////////////////////////////////
  // player position and size vars
  int x;
  int y;
  int w;
  int h;
  color c;
  // player movement speed and jumping vars
  int speed;
  boolean isMovingLeft;
  boolean isMovingRight;
  boolean isJumping;
  boolean isFalling;
  int jumpHeight;
  int highestY;
  // player hitbox vars
  int top;
  int bottom;
  int left;
  int right;
  // player health vars
  int maxHealth;
  int health;

  int heartX;
  int heartY;
  int heartD;
  color fullHeart;
  color emptyHeart;
  // health potion
  int potionX;
  int potionY;
  int potionD;
  int maxPotionAmount;
  int potionAmount;
  color potionC;
  boolean isPotionEmpty;
  // direction vars
  boolean isFacingLeft;
  boolean isFacingRight;
  // player attack vars
  int attack1X;
  int attack1Y;
  int attack1W;
  int attack1H;
  int attack1R;

  int attack1Top;
  int attack1Bottom;
  int attack1Left;
  int attack1Right;

  int meleeDamage;
  int frame;
  int attackCooldown;
  boolean canAttack = true;
  boolean startFrames = false;

  ///////////////////////////////////////////////////////////////////////////////////////
  // player constructor var
  Player(int startingX, int startingY, int startingW, int startingH) {
    // initialize player vars
    x = startingX;
    y = startingY;
    w = startingW;
    h = startingH;
    c = color(255);
    // player movement vars
    speed = 12;

    jumpHeight = 225;
    highestY = y - jumpHeight;

    isMovingRight = false;
    isMovingLeft = false;
    isJumping = false;
    isFalling = false;
    // player hitbox
    top = y - h/2;
    bottom = y + h/2;
    left = x - w/2;
    right = x + w/2;
    // player attack hitbox
    attack1X = x;
    attack1Y = y;
    attack1W = 10;
    attack1H = 50;
    attack1R = 100;

    attack1Top = attack1Y - attack1H/2;
    attack1Bottom = attack1Y + attack1H/2;
    attack1Left = attack1X - attack1W/2;
    attack1Right = attack1X + attack1W/2;

    meleeDamage = 1;
    canAttack = true;
    frame = 0;

    maxHealth = 3;
    health = maxHealth;
    heartX = 100;
    heartY = 50;
    heartD = 75;
    fullHeart = color(200, 0, 0);
    emptyHeart = color(50);

    maxPotionAmount = 1;
    potionAmount = maxPotionAmount;

    isFacingLeft = false;
    isFacingRight = false;
  }
  ////////////////////////////////////////////////////////////////////////////
  //draw the player
  void render() {
    fill(c);
    rect(x, y, w, h);
  }
  ///////////////////////////////////////////////////////////////////////
  // draw healthbar
  void drawHealthBar() {
    for (int i = 0; i < maxHealth; i++) {
      int hX = heartX + (i * 90);

      if (i < health) {
        fill(fullHeart);
        circle(hX, heartY, heartD);
      } else {
        fill(emptyHeart);
        circle(hX, heartY, heartD);
      }
    }
  }


  /////////////////////////////////////////////////////////////////////////
  // player movment functions
  void move() {
    top = y - h/2;
    bottom = y + h/2;
    left = x - w/2;
    right = x + w/2;

    if (isMovingLeft == true) {
      x -= speed;
    } else if (isMovingLeft == false) {
      x = x + 0;
    }
    if (isMovingRight == true) {
      x += speed;
    } else if (isMovingRight == false) {
      x = x + 0;
    }
  }
  //////////////////////////////////////////////////////////////////////////////////////////////
  // player jump functions
  void jump() {
    if (isJumping == true) {
      y -= speed;
    }
    if (isJumping == false) {
      y = y + 0;
    }
  }

  void falling() {
    if (isFalling == true) {
      y += speed;
    }
    if (y >= topOfFloor - h/2) {
      isFalling = false;
    }
  }

  void topOfJump () {
    if (y <= highestY) {
      isJumping = false;
      player.isFalling = true;
    }
  }
  ///////////////////////////////////////////////////////////////////////////////////////////////
  // tells what way the player is facing
  void directions() {
    if (isMovingLeft == true) {
      isFacingLeft = true;
      isFacingRight = false;
    }
    if (isMovingRight == true) {
      isFacingRight = true;
      isFacingLeft = false;
    }
  }
  ///////////////////////////////////////////////////////////////////////////////////////////////////
  // attack function for player
  void attack() {
    attack1X = x;
    attack1Y = y;
    attackCooldown = 40;

    if (isFacingLeft == true) {
      attack1X = x - attack1R;
    }
    if (isFacingRight == true) {
      attack1X = x + attack1R;
    }
  
    attack1Top = attack1Y - attack1H/2;
    attack1Bottom = attack1Y + attack1H/2;
    attack1Left = attack1X - attack1R/2;
    attack1Right = attack1X + attack1R/2;

    if (canAttack == true && (key == 'l' || key == 'L')) {
      canAttack = false;
      startFrames = true;
      if (isFacingLeft == true) {
        fill(0, 0, 200);
        rect(attack1X - attack1R, attack1Y, attack1W, attack1H);
        if (boss.top <= attack1Bottom &&
          boss.bottom >= attack1Top &&
          boss.left <= attack1Right &&
          boss.right >= attack1Left) {
          boss.health -= meleeDamage;
        }
      }
      if (isFacingRight == true) {
        fill(0, 0, 200);
        rect(attack1X + attack1R, attack1Y, attack1W, attack1H);
        if (boss.top <= attack1Bottom &&
          boss.bottom >= attack1Top &&
          boss.left <= attack1Right &&
          boss.right >= attack1Left) {
          boss.health -= meleeDamage;
        }
      }
    }
  }
  ///////////////////////////////////////////////////////////////////////////////////////////////////
  // health potion
  void healingPotionRender() {
    stroke(0);
    strokeWeight(2);

    potionX = 50;
    potionY = height - 50;
    potionD = 150;
    potionC = color(#7E00FF);
    isPotionEmpty = false;

    fill(potionC);
    circle(potionX, potionY, potionD);
    fill(0);
    textSize(70);
    text(potionAmount, potionX, potionY + 20);

    if (potionAmount == 0) {
      potionC = color(20);
    }
  }
}
