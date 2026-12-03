class Boss {
  /////////////////////////////////////////////////////////////////////////////////////
  // boss position and size vars
  int x;
  int y;
  int w;
  int h;

  int speed;
  boolean isGrounded;

  int position1;
  int position2;
  int position3;
  // boss hurbox vars
  int top;
  int bottom;
  int left;
  int right;
  // boss attack hitbox
  int attack1X;
  int attack1Y;
  int attack1W;
  int attack1H;

  int attackTop;
  int attackBottom;
  int attackLeft;
  int attackRight;
  // boss attack timer vars
  int frame;
  int attackCooldown;

  int startTime;
  int currentTime;
  int interval = 2000;
  boolean attack1 = false;

  // boss health
  float health;
  float healthBar1;
  float healthBar2;
  float healthBar3;

  float healthBarX = width/2;
  float healthBarY = height - 50;
  float healthBarW = 600;
  float healthBarH = 25;

  Boss(int startingX, int startingY, int startingW, int startingH) {
    // initialize boss vars
    x =  startingX;
    y =  startingY;
    w =  startingW;
    h =  startingH;

    speed = 20;
    isGrounded = false;

    position1 = width/4;
    position2 = width/2;
    position3 = width/2 + width/4;

    // boss attack hitbox vars
    attack1W = 800;
    attack1H = 200;
    attack1X = x;
    attack1Y = y + attack1H/2;

    frame = 0;

    attackTop = attack1Y - attack1H/2;
    attackBottom = attack1Y + attack1H/2;
    attackLeft = attack1X - attack1W/2;
    attackRight = attack1X + attack1W/2;

    healthBar1 = 100;
    healthBar2 = 200;
    healthBar3 = 400;
    health = healthBar1;

    // boss attack timer (unfinished)
    startTime = millis();
  }
  void render() {
    rect(x, y, w, h);
  }
  void hurtbox() {
    // boss hurtbox vars
    top = y - h/2;
    bottom = y + h/2;
    left = x - w/2;
    right = x + w/2;
  }
  // boss health bar
  void healthBar(float h) {

    h = healthBar1;

    fill(0, 255, 0);
    noStroke();
    float currentWidth = (health / h) * healthBarW;
    rect(healthBarX, healthBarY, currentWidth, healthBarH);
  }

  void move() {
  }

  void attack() {
    currentTime = millis();
    if (isGrounded == true) {
      frame++;
      attackCooldown = 120;
      if (frame == 1) {
        fill(#FEFF03);
        rect(attack1X, attack1Y, attack1W, attack1H);
        // println("timer has triggered");
        attack1 = true;
        if (player.top <= attackBottom &&
          player.bottom >= attackTop &&
          player.left <= attackRight &&
          player.right >= attackLeft) {
          // println("player hit");
          player.health--;
        }
        attack1 = false;
        startTime = millis();
      }
      if (frame == attackCooldown) {
        frame = 0;
      }
    }
  }
}
