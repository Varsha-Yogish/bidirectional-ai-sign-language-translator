# Training Lab multi-sign collection fix

## What was wrong

The Training Lab's animation-frame camera loop was created when the camera started and retained the first React `label` value in its closure. Selecting another label changed the UI, but the already-running loop continued tagging new samples with the original label. This made it appear that only one sign could be trained.

## What changed

- The camera loop now reads the current label and target from refs on every capture.
- Samples are persisted after each update, including incomplete batches.
- A label cannot mix one-hand and two-hand feature lengths; if the hand count changes while collecting that label, collection pauses with an explanation.
- Building the custom 21-class model is blocked until every one of the 21 labels has at least 20 samples.
- The model metadata records the per-class sample counts and marks the model as a complete 21-class training set only after those checks pass.

## How to train

1. Open AI Training Lab and start the training camera.
2. Select a label and collect samples while holding that unique gesture.
3. Stop collecting, select the next label, and repeat. The camera may remain running; the capture loop now follows the selected label.
4. Train all 21 labels. At least 20 samples per label are required to build; 100-200 varied samples per label are recommended.
5. Keep the same hand count for all samples of an individual label.
6. Build KNN Package, restart the main recognition camera, and test each gesture with new examples.

## Scope and limitations

This is a custom, user-defined, static hand-pose classifier. The five-pose bundled model is not a trained 21-gesture model. The 21 custom labels become available after the user collects examples for each class. Signs whose identity depends on motion, timing, or transitions require a temporal sequence model; a single-frame KNN classifier cannot learn those motion features. Translation to English, Kannada, Tamil, Telugu, and Malayalam changes the text/speech output, not the gesture vocabulary.
