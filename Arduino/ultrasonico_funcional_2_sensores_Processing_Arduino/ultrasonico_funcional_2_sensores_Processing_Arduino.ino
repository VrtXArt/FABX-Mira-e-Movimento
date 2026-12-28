// Pinos Sensor 1
const int trigPin1 = 8;
const int echoPin1 = 9;

// Pinos Sensor 2
const int trigPin2 = 12;
const int echoPin2 = 13;

void setup() {
  Serial.begin(9600);
  pinMode(trigPin1, OUTPUT); pinMode(echoPin1, INPUT);
  pinMode(trigPin2, OUTPUT); pinMode(echoPin2, INPUT);
}

void loop() {
  int d1 = readDistance(trigPin1, echoPin1);
  int d2 = readDistance(trigPin2, echoPin2);

  // Envia em uma linha só, no formato:
  // Sensor1:25;Sensor2:18
  //Serial.print("Sensor1:");
  //Serial.print(d1);
  //Serial.print(";Sensor2:");
  //Serial.println(d2);
  Serial.print(d1);
  Serial.print(",");
  Serial.println(d2);


  delay(100); // leitura suave
}

int readDistance(int trig, int echo) {
  digitalWrite(trig, LOW);
  delayMicroseconds(2);
  digitalWrite(trig, HIGH);
  delayMicroseconds(10);
  digitalWrite(trig, LOW);
  //long duracao = pulseIn(echo, HIGH, 30000);
  //int distancia = duracao * 0.034 / 2;
  //return distancia;
  long duracao = pulseIn(echo, HIGH, 30000);
  if (duracao == 0) return -1; // Sem resposta
  int distancia = duracao * 0.034 / 2;
  return distancia;

}
