class Camera {
  float yaw;    // right-left turn degree
  float pitch;  // down-up turn degree
  float fov;

  float yawLeft, yawRight;
  float pitchUp, pitchDown;
  float fovMin, fovMax;

  float zoomSpeed = 0.02;

  Camera() {
    yaw = 0; // straight at start
    pitch = radians(30); // 30 degree down at start
    fov = PI/3; // 60 degree field-of-view at start

    yawLeft = radians(-75);  // 75 degree left limit
    yawRight = radians(75);  // 75 degree right limit
    pitchUp = radians(-15); // 15 degree up limit
    pitchDown = radians(75);  // 75 degree down limit
    fovMin = radians(30);  // 30 degree zoom in limit
    fovMax = radians(60);  // 60 degree zoom out limit
  }
  
  // helper to return x,y,z location of the eye
  PVector getEye() {
    return new PVector(width/2.0, height/2.0, (height/2.0) / tan(PI/6));
  }
  
  // helper to return x,y,z location for direction
  PVector getLookDir() {
    return new PVector(sin(yaw)*cos(pitch), sin(pitch), (-1)*cos(yaw)*cos(pitch));
  }

  // update camera coordinates
  void update() {
    yaw = map(mouseX, 0, width, yawLeft, yawRight); // map mouseX coordinates into yaw (left-right)
    pitch = map(mouseY, 0, height, pitchUp, pitchDown); // map mouseY coordinates into pitch (up-down)
  }

  // draw camera
  void applyCamera() {
    PVector eye = getEye();
    PVector dir = getLookDir();

    camera(eye.x, eye.y, eye.z,
           eye.x + dir.x, eye.y + dir.y, eye.z + dir.z,
           0, 1, 0); // move the camera
    
    perspective(fov, float(width)/float(height), 1, 20000); // apply perspective
  }

  // function to zoom in or out
  void handleZoom(float e) {
    fov += e * zoomSpeed; // increase or decrease the fov by scrolling speed
    fov = constrain(fov, fovMin, fovMax); // limit the fov between min and max
  }
  
  // find the location for given distance
  PVector getLookTarget(float distance) {
    PVector eye = getEye();
    PVector dir = getLookDir();
    
    return new PVector(eye.x + dir.x * distance,
                       eye.y + dir.y * distance,
                       eye.z + dir.z * distance);
  }
  
  // find 3D vectors for 2D elements
  PVector screenToWorld(float sx, float sy, float depth) {
    PVector eye = getEye();
    PVector dir = getLookDir();
    
    PVector worldUp = new PVector(0, 1, 0); // up of the world
    PVector right = dir.cross(worldUp).normalize(); // right of the camera
    PVector up = right.cross(dir).normalize(); // up of the camera
    
    float scale = depth / eye.z;
    float ox = (sx - width / 2.0) * scale;
    float oy = (sy - height / 2.0) * scale;
    
    return new PVector(
      eye.x + dir.x * depth + right.x * ox + up.x * oy,
      eye.y + dir.y * depth + up.y * oy,
      eye.z + dir.z * depth + right.z * ox + up.z * oy
    );
  }
  
  // find the x,y,z points for ground
  PVector getLookGroundHit(float groundY) {
    PVector eye = getEye();
    PVector dir = getLookDir();

    if (dir.y <= 0) { // return the x,y,z while looking to sky
      return getLookTarget(2000);
    }

    float t = (groundY - eye.y) / dir.y; // find distance to the ground
    
    return new PVector(eye.x + dir.x * t,
                       groundY,
                       eye.z + dir.z * t);
  }
}
