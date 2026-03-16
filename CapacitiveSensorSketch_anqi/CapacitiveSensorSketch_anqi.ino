#include <CapacitiveSensor.h>

CapacitiveSensor   cs_4_2 = CapacitiveSensor(4,2); 
const int ledPin = 8;    // the number of the LED pin

void setup()                    
{
   cs_4_2.set_CS_AutocaL_Millis(0xFFFFFFFF); 
   Serial.begin(9600);
   pinMode(ledPin, OUTPUT);
}

void loop()                    
{
    long start = millis();
    long total1 =  cs_4_2.capacitiveSensor(30);

    Serial.println(total1);  // print sensor output 1

    delay(10);       
    if (total1 <= 40) {
        // turn LED on:
        digitalWrite(ledPin, HIGH);
    } else {
        // turn LED off:
        digitalWrite(ledPin, LOW);
    }
}
