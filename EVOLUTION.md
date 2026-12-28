[Mira e Movimento — Alvo em Ação](README.md) · [Português](EVOLUCAO.md)

# Between the Ball and the Target

*Development of the work · FABX Art*

> If you plan to take part, you may want to save this page for later. It gives away the secret of the game.

The person who paints the black ball knows exactly where they left it. Why, then, would they have to search for it?

## A point of meaning

In the proposal presented to Sesc, the painting is a living terrain. Each participant invents a world with the materials at hand. It might begin with a charcoal line, a stain of paint or a mesh of colored pencil strokes. At some point, the artist chooses a place for the black ball.

Painting the ball is also a way of deciding where to direct a future gesture. That small circle has a role to play in the life of the image. It becomes the target, a point of meaning in a world just brought into being.

Between painting and playing, the image passes through a computer. In that passage, the ball and the target can part ways.

## Two spheres, two gestures

In July 2025, early experiments with BoofCV began with a practical question. The ball could appear anywhere, surrounded by colors, textures and other marks. How could the program find it in each new drawing?

As the lens evolved, control shifted from a mouse to hands moving in front of two ultrasonic sensors. An Arduino sends distance readings to Processing. One hand guides the horizontal movement, the other the vertical. On screen, a second sphere, made of light, travels across the digitized painting.

The black ball stays where the hand drew it. The sphere of light follows that same hand through the air, trailing slightly behind. Beneath the lens, lines widen and bend. As the gesture gathers momentum, a breath becomes audible. For a moment, the painting seems to breathe in time with the person moving through it.

When the lens reaches the target, a flash, a blast of sound and a scattering of particles return the gesture to the participant. The surprise lay in where this happened.

## Where the image responds

In the workshops, the two spheres sometimes met on the first try. The light reached the black ball and the painting responded right there.

In other drawings, the lens passed over the ball and nothing exploded. A little farther along, it crossed a small patch of color and the explosion came.

The program looks for dark regions in a grayscale rendering of the image. It compares the proportions and sizes of the rectangles enclosing their contours. An irregular smudge can meet those criteria. A ball connected to another stroke can fall outside them. Even a pale area inside the chosen rectangle can trigger the effects.

The same image could surprise both the painter and the programmer. The ball stayed in plain sight. The target revealed itself through the event.

## Back to paper

At this point, the workshop took an extra turn. Participants went back to their paintings, deepened a color, changed a shape or reworked an entire area. Then they digitized the work again and returned to the sensors.

Each attempt brought a choice. What is worth changing in the painting? How much of the drawing do you want to keep intact as you try to get the machine to recognize the ball? What if the most interesting place for the explosion is the one you found by chance?

In later conversations about the workshop, the search for a target raised questions about meaning, frustration, persistence and changes of strategy. One question runs through the whole process. When the response we expect never comes, what do we do with the freedom to try another way?

Feedback takes a tangible form here. A moment of light and sound on screen can leave a permanent mark on paper.

## Why the error stayed

FABX Art chose to preserve the imperfect recognition. Adjusting the detector to favor the ball every time could erase the very discovery that drew people back to painting.

During play, the rules of recognition remain a secret. There is time to explore through touch, sight and listening. Later, the open code offers a way to retrace the process from within and investigate why that particular smudge in that particular painting became the target.

[How the program selects a target](TECHNICAL.md) · [Explore the Processing source](ponto_preto_11_com_som_explosao/)

[How to scan and load another painting](TECHNICAL.md#how-to-use-another-painting)

---

*This account draws on the proposal submitted to Sesc, development records from 2025, workshop discussions in 2026 and FABX Art’s recollections of working with participants at Sesc Pompeia and Sesc Campinas. The questions are reflections on the work.*
