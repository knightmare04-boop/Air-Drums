/*
 * Air Drums - PC Listener App
 * Run this software on your computer while the Arduino is connected via USB.
 * It listens for 'S', 'H', 'T', 'C' and plays recorded drum samples.
 */

import processing.serial.*;
import processing.sound.*;

Serial myPort;      // The serial port
SoundFile snare;   // Sound objects for each drum
SoundFile hihat;
SoundFile tom;
SoundFile crash;

void setup() {
  size(400, 200); // Simple display window
  background(50);
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(24);
  text("Air Drums PC: ACTIVE", width/2, height/2);

  // 1. Initialize SoundFiles:
  // *** CRITICAL: Update these filenames to match the files you added to your sketch data folder! ***
  snare = new SoundFile(this, "snare.mp3");
  hihat = new SoundFile(this, "hihat.mp3");
  tom   = new SoundFile(this, "tom.mp3");
  crash = new SoundFile(this, "crash.mp3");

  // 2. Initialize Serial Port:
  // Print all available serial ports to the console.
  printArray(Serial.list());

  // Set the correct port number in the list.
  // Check the list in the bottom console. If your Arduino is, e.g., the second item, use Serial.list()[1].
  // COM ports (Windows) often look like "COM4".
  String portName = Serial.list()[0]; // CHANGE the [0] index to match your Arduino's port!
  println("Connecting to port: " + portName);

  // Open the port at 115200 baud (MUST match the Arduino code).
  myPort = new Serial(this, portName, 115200);
  // Only trigger a 'serialEvent' when a complete byte/character arrives.
  myPort.buffer(1);
}

void draw() {
  // We handle logic in serialEvent, so draw can remain minimal.
}

// Function that runs every time data arrives from the Arduino.
void serialEvent(Serial myPort) {
  // Read the single incoming character.
  char inByte = myPort.readChar();
  println("Received character: " + inByte);

  // Analyze the character and trigger the corresponding high-quality sound.
  switch (inByte) {
    case 'S':
      println("TRIGGERED: SNARE");
      snare.play(); // Play the high-quality sound file
      break;
    case 'H':
      println("TRIGGERED: HI-HAT");
      hihat.play();
      break;
    case 'T':
      println("TRIGGERED: TOM");
      tom.play();
      break;
    case 'C':
      println("TRIGGERED: CRASH");
      crash.play();
      break;
  }
}
