class Button {
  //Button class vars
  int x;
  int y;
  int s;
  color c;
  boolean pressed;
  boolean visible;
  ///////////////////////////////////////////////////////////////////////////////////////
  //constructor function for buttons
  Button(int startingX, int startingY, int startingSize, color startingColor) {
    x = startingX;
    y = startingY;
    s = startingSize;
    c = startingColor;
    
    visible = true;
  }
  ////////////////////////////////////////////////////////////////////////////////////////
  //draws button
  void render () {
    fill(c);
    square(x, y, s);
  }
  //////////////////////////////////////////////////////////////////////////////////////
  //checks if a button has been pressed
  void isPressed() {
    int top = y - s/2;
    int bottom = y + s/2;
    int left = x - s/2;
    int right = x + s/2;

    if (mousePressed == true &&
      mouseX > left &&
      mouseX < right &&
      mouseY > top &&
      mouseY < bottom) {
      pressed = true;

    } else {
      pressed = false;

    }
  }
}
