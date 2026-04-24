//This is the I2C Master, this will send the data to the Slave
#include <Wire.h>

const int analogInput = A0;
int analogValue;
int mapped_analogValue;

const int slaveAddress = 15;
const int dataSize = 4;

void setup()
{
  Wire.begin();

  Serial.begin(9600);
}

void loop()
{
  delay(50);

  analogValue = analogRead(analogInput);
  Serial.println(analogValue);

  mapped_analogValue = map(analogValue, 0, 1023, 0, 255);

  Wire.beginTransmission(slaveAddress);
  Wire.write(mapped_analogValue);
  Wire.endTransmission();
}