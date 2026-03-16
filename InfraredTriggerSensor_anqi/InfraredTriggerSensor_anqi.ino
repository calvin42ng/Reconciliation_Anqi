#define IR_PIN 2

void setup() {
  Serial.begin(9600);        // 初始化串口通信
  pinMode(IR_PIN, INPUT);    // 设置红外传感器为输入模式
}

void loop() {
  int sensorValue = digitalRead(IR_PIN);  // 读取传感器值
  
  if (sensorValue == LOW) {  // 检测到人（通常LOW表示有障碍）
    Serial.println("Person detected!");
  } else {
    Serial.println("No Person");
  }
  delay(200); 
}