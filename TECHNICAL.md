# Setup and testing

[Home](README.md) · [Português](TECNICO.md)

1. Work on a copy. The historical reference environment is Ubuntu 22.04 with Processing 4.3.4 in Java mode, P2D, Serial, Sound, BoofCV for Processing and GeoRegression. Exact library versions still need checking on the Dell. Compatibility with later Processing releases is unverified.
2. Connect an Arduino with two ultrasonic sensors. Open [the Arduino sketch](Arduino/ultrasonico_funcional_2_sensores_Processing_Arduino/ultrasonico_funcional_2_sensores_Processing_Arduino.ino) in the IDE, select the board and port and upload. Check TRIG/ECHO pins for X (8/9) and Y (12/13). Active output is numeric, e.g. `15,22`. Labeled output is commented out. No echo returns −1 for that axis. The sketch opens the first serial port at 9600 baud. Close other readers and verify that the Arduino is first before running. Send two distances in centimeters separated by a comma, e.g. `15,22`, followed by LF. The first value controls X and the second Y.
3. Open `ponto_preto_11_com_som_explosao/ponto_preto_11_com_som_explosao.pde`. Keep tabs, shaders and images together. Run the sketch and move each hand independently between 5 and 40 cm. Check both axes, the breath sound and the audiovisual response at the target.

## How to use another painting

1. Scan or photograph the artwork and save a copy as `my_painting.jpeg`. A portrait 3:4 image works best. The program resizes it to 720 × 960 pixels.
2. Inside `ponto_preto_11_com_som_explosao`, create a `data` subfolder if needed. Save the new image as `data/my_painting.jpeg`. Keep the three original paintings in the sketch root.
3. Open `ponto_preto_11_com_som_explosao.pde`. In `setup()`, replace the active line `input = loadImage("bola 2.jpeg");` with the line below. The example starting with `//` is a comment.

```java
input = loadImage("my_painting.jpeg");
```

4. If you use a different filename, match the spelling, extension, capitalization and spaces exactly. For a PNG file, for example, use `input = loadImage("my_painting.png");`. Save the PDE and restart the sketch to analyze the new painting.

To try another painting without editing the code again, replace only the copy at `data/my_painting.jpeg` and restart. To return to the original painting, restore the line with `bola 2.jpeg`.


## Spoiler · Target selection

BoofCV converts the image to grayscale. The sketch selects values below 50 and groups connected pixels, including diagonal neighbors. It derives width and height from the extrema of each outer contour. Among boxes with 0.75 < width/height < 1.25, the largest width × height wins. The first wins ties. Neither circularity nor fill is tested. A small dark smudge can win if larger regions are excluded. Without a valid candidate there is no target.

Each axis updates its destination only for values strictly between 5 and 40. The lens travels 10% of the remaining distance per frame. When its center enters the blue rectangle, the outline turns red and flash, particles and impact sound activate. Leaving stops the impact sound.

Original files are listed in `SHA256SUMS`. On Ubuntu run `sha256sum -c SHA256SUMS` from the extracted root to verify integrity. This review was based on source inspection without a hardware test.
