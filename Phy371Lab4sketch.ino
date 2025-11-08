void setup() {
  Serial.begin(9600);
  Serial.println("millis, Value");
  
}
void loop() {
  int sensorValue = analogRead(A1);
  if (millis() < 10000);{
    Serial.println(millis());
    Serial.println(',');
    Serial.println(sensorValue);
  }
  delay(1);
}
