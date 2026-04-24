//This is the I2C Slave, this will reeive the data, and let the LED blink
#include <Wire.h>

int serialValue;

const int LEDOut = 9;
const int slaveAddress = 15;
const int dataSize = 4;

void receiveEvent()
{
  while(Wire.available())
  {
    serialValue = Wire.read();
  }
  Serial.println(serialValue);
}

void setup()
{
  pinMode(LEDOut, OUTPUT);

  Wire.begin(slaveAddress);
  Wire.onReceive(receiveEvent);

  Serial.begin(9600);
}

void loop()
{
  analogWrite(LEDOut, serialValue);
}