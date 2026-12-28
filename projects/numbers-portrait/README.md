# Numbers Portrait — "When math meets art"

A face drawn only with digits. Upload a photo and thousands of numbers
fly in and assemble into the portrait — move your mouse through it and
the digits scatter, then return.

Built with plain HTML, CSS and JavaScript (Canvas). No libraries.

## Run it

Open `index.html` in a browser, or serve the folder locally:

```bash
python3 -m http.server 8000
# then open http://localhost:8000/projects/numbers-portrait/
```

Then click **Upload a photo**. A centred, well-lit face works best.
No photo is bundled with this project, and uploaded photos never leave
your browser.

## How it works

1. **Sample** — the photo is drawn onto a small off-screen canvas
   (150 columns), so each cell is one pixel sample.
2. **Brightness → digit** — each cell's luminance decides whether a
   digit (0–9) is placed there and how bright it is. Dark areas get no
   digit, so the face emerges from the numbers. A polygon mask cuts
   away the background around the face.
3. **Particles** — every digit is a particle with spring physics. It
   starts at a random position and flies to its place in the face,
   revealed diagonally.
4. **Interaction** — the cursor repels nearby digits; the Scatter
   button blows the portrait apart and reassembles it; digits flicker
   occasionally so the portrait feels alive.

## Things to try

- `COLS = 150` in the code controls density — raise it for finer detail.
- The `color:` line controls the warm ivory palette.
- Set `PHOTO_SRC` to a local image path to load a default photo.
- **PNG save** downloads the current frame as an image.

## Author

Md Eahasan Asif Tamim — creative coding practice, December 2026.
