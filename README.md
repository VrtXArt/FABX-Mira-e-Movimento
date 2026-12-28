**English** · [Português](README_PT.md)

# Mira e Movimento — Alvo em Ação

**FABX Art**

*Interactive art, sensory exploration and creative coding*

**Can a painting keep unfolding after it is finished?**

The first part of the gesture stays on paper. The second takes place in the air.

In *Mira e Movimento*, each participant creates an image with paint, charcoal, colored pencils or other drawing materials. Somewhere among the marks, lines and textures, they add a black ball. It becomes the target they will search for with their body, inside their own painting.

[Watch video 1](https://youtu.be/JVMuFZpLtgI) · [Watch video 2](https://youtu.be/TY2G6_yhFxA)

## From paper into space

Once the painting has been digitized, the participant moves their hands again, this time in front of two ultrasonic sensors. One gesture guides a lens horizontally. The other guides it vertically. An Arduino measures the distances and sends both values over a serial connection to Processing, which translates them into screen coordinates.

The luminous lens trails the hands by a fraction of a second. Beneath it, GLSL shaders magnify and bend the marks. As the lens crosses a brushstroke, a breath-like sound may emerge. Processing Sound synthesizes it in real time from filtered white noise in response to movement along each axis.

When the center of the lens reaches the region the program identified as the target using the BoofCV computer vision library, a flash of light, a burst of particles and a blast of sound punctuate the search.

## Between gesture and response

There is the spot we chose while painting, the spot we reach for with our hands and the spot where the image responds. What happens in the space between them?

In the workshops, the search sometimes ended on the first try. At other times it continued back at the table. A color deepened, a shape changed, an entire area was painted over. Each time the painting was digitized again, the body resumed its search in an image that already bore the traces of the previous encounter.

Through this back-and-forth, the computer’s response becomes part of the painting process.

## Workshops

- Sesc Pompeia — São Paulo, Brazil
- Sesc Campinas — Campinas, Brazil

## Play and explore

The version preserved here uses Processing 4.3.4 in Java mode, BoofCV, Processing Sound, GLSL shaders and an Arduino with two ultrasonic sensors.

To discover the game through play, save the recognition details for later. The workshop account and technical notes reveal the secret of the target.

- [Artistic development and workshop account](EVOLUTION.md)
- [Setup, serial communication and target recognition](TECHNICAL.md)
- [Processing source](ponto_preto_11_com_som_explosao/) · [Arduino source](Arduino/)

## How to use another painting

1. Scan or photograph the artwork and save a copy as `my_painting.jpeg`. A portrait 3:4 image works best. The program resizes it to 720 × 960 pixels.
2. Inside `ponto_preto_11_com_som_explosao`, create a `data` subfolder if needed. Save the new image as `data/my_painting.jpeg`. Keep the three original paintings in the sketch root.
3. Open `ponto_preto_11_com_som_explosao.pde`. In `setup()`, replace the active line `input = loadImage("bola 2.jpeg");` with the line below. The example starting with `//` is a comment.

```java
input = loadImage("my_painting.jpeg");
```

4. If you use a different filename, match the spelling, extension, capitalization and spaces exactly. For a PNG file, for example, use `input = loadImage("my_painting.png");`. Save the PDE and restart the sketch to analyze the new painting.

To try another painting without editing the code again, replace only the copy at `data/my_painting.jpeg` and restart. To return to the original painting, restore the line with `bola 2.jpeg`.

## Authorship and collaboration

Artistic concept, paintings featured in this repository, development of the interactive experience and workshop facilitation by FABX Art. ChatGPT assisted with research, programming and documentation.

I share the code so others can study how a gesture becomes image and sound. I welcome accounts of new experiments, questions and proposals for exploring other relationships between bodies, painting and technology. When sharing a variation, describe your changes and credit the artwork, images and libraries used.
