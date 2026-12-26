# Custom 21-gesture recognition setup

## What is connected
- MediaPipe detects 21 hand landmarks per hand.
- The live camera classifies landmark vectors with K-nearest neighbours (KNN).
- The Training Lab provides 21 exact labels matching the demonstration library.
- Training examples are saved in this browser profile every 20 captured samples; the built model is saved as `signai-trained-model-v2` and can also be downloaded as a JSON backup.
- One-hand (63-feature) and static two-hand (126-feature) examples are supported.
- Weak or distant matches are rejected as `NOT RECOGNIZED`.
- Output glosses and speech are available in English, Kannada, Tamil, Telugu and Malayalam.

## Teach each demonstration gesture
1. Open AI Training Lab and start the camera.
2. Choose one of the 21 labels.
3. Perform the unique, repeatable held pose you want that label to represent and collect examples.
4. Capture at least 100–200 samples per label as a starting point. Vary distance, angle, lighting and signer; avoid relying only on consecutive near-identical frames.
5. Repeat for all 21 labels.
6. Click **Build KNN Package**. It saves the model to this browser and downloads a JSON backup.
7. Restart the main camera and test with fresh examples that were not part of training.

## Limits
- The bundled model is a generic five-pose example. It is not pre-trained for the 21 custom labels.
- Static KNN recognises held poses. If a gesture depends on movement, direction, or a sequence, static snapshots cannot reliably identify it; a temporal video model is required.
- Two-hand training examples must use the same hand ordering as the live detector.
- Translation languages change the text and speech output, not the gesture model. The same 21 custom labels are used for all five output languages.
- Do not claim 21-label accuracy until all classes have training samples and have been evaluated on separate test recordings. Keep uncertain inputs as `NOT RECOGNIZED`.
