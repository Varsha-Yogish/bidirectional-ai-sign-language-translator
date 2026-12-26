# 21-label model integration report

## Integrated model
- Source: `sign_model_training_v2 (3).json` supplied on 26 December 2026.
- Packaged at: `public/models/sign_model.json`.
- Model type: KNN, version 2.0.
- Samples: 2,024 across all 21 expected labels.
- Class counts: 20 for `SEE YOU`, 100 for each other class except `HELLO` (104).
- Feature dimensions: 63 values for one hand; 126 values for two hands.
- Two-hand labels in this model: `HOW ARE YOU?`, `GOD BLESS`, `NO`, `TAKE CARE`.
- One-hand labels: the remaining 17 labels.

## Runtime changes
- Live and training feature normalization use the same wrist-relative coordinates and wrist-to-middle-MCP scale.
- Live KNN filters samples by feature length, so 63-feature samples are compared only with one-hand samples and 126-feature samples only with two-hand samples.
- Browser-stored models are accepted only if all 21 labels have at least 20 finite samples of valid 63/126 dimensions. Incomplete/old browser models cannot replace the packaged complete model.
- Low-confidence / distant predictions continue to be rejected as `NOT RECOGNIZED`.

## Sanity check (not a real-world accuracy claim)
A random 80/20 within-dataset holdout check accepted 400 of 404 test frames and classified 393 of those accepted frames correctly (98.25% accepted-frame accuracy). Because samples were captured from video at short intervals, adjacent frames may be highly similar and may leak signer/session conditions across the random split. This number is **not** an independent test-set result and must not be presented as the app's real-world accuracy.

## Important limitations
- The model is a static landmark KNN. It can identify held poses represented in the training data; it does not learn movement trajectories. Dynamic signs such as a wave or signs whose meaning depends on direction/sequence need a temporal model and separate video-sequence training.
- Four labels require two hands. Demonstrate those with both hands visible; the other 17 labels were trained as one-hand gestures.
- The model labels are the project's custom vocabulary. They are not certification that the gestures are official ISL or Karnataka ISL signs.
- Actual webcam testing with a signer, lighting and camera different from training is still required before claiming accuracy.
