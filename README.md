# BIDIRECTIONAL AI SIGN LANGUAGE TRANSLATOR

A React + Vite application using MediaPipe hand landmarks and a custom KNN gesture model. It includes camera recognition, a 21-label gesture library, a Training Lab, text/speech output in English, Kannada, Tamil, Telugu and Malayalam, PWA installation support, and an Electron Windows desktop wrapper.

## Important: open the correct folder

The project root is the folder that contains `package.json`, `src`, `public`, `electron`, and `vite.config.js`. Open that folder in VS Code. Do not run npm from a parent folder that only contains another `app` folder.

## Requirements

- Windows 10/11
- Node.js 22 LTS (22.12 or later recommended for the included Electron toolchain)
- Internet connection for the first dependency installation
- Webcam for gesture recognition

Check Node/npm:

```powershell
node -v
npm -v
```

## Run locally

Open PowerShell in this project root (where `package.json` is visible), then run:

```powershell
npm install
npm run dev
```

Open the localhost URL printed by Vite, normally `http://localhost:5173`, and allow camera access.

## Included gesture model

The packaged `public/models/sign_model.json` contains a custom KNN dataset for 21 labels and 2,024 samples. It contains both 63-feature one-hand samples and 126-feature two-hand samples. `SEE YOU` currently has 20 samples; most other labels have 100, with `HELLO` having 104.

These counts confirm that the labels and samples are present in the file; they do **not** prove real-world webcam accuracy. Validate each label using fresh camera attempts, different lighting, distances and hand positions. `NO` is trained with two hands in the current bundled data. The app should reject uncertain inputs rather than invent a label. Static landmark KNN works best for held poses; signs that depend on movement need temporal sequence training.

The 21 labels are custom demonstration vocabulary, not a verified official ISL dictionary. The same gesture label is mapped to translated text/speech for English, Kannada, Tamil, Telugu and Malayalam; language selection does not create separate sign-language systems. Demonstration pictures are prompts, not verified sign-language reference videos.

## Netlify web deployment

This repository includes `netlify.toml` with:

- Build command: `npm run build`
- Publish directory: `app-dist`

Deploy using Netlify:

1. Push this project folder to a GitHub repository.
2. In Netlify, choose **Add new site → Import an existing project** and connect that repository.
3. Confirm build command `npm run build` and publish directory `app-dist`.
4. Deploy. Use the generated HTTPS URL to test camera access.

You can also use Netlify's manual deploy only after running `npm install` and `npm run build`; upload the generated `app-dist` folder. Do not upload the source folder as the published site.

## Install on mobile / desktop browser (PWA)

After deployment to HTTPS:

- Android: open the site in Chrome and choose **Install app** or **Add to Home screen**.
- iPhone: open in Safari, tap Share, then **Add to Home Screen**.
- Desktop Chrome/Edge: use the install icon in the address bar or the browser menu if offered.

Camera access requires HTTPS on deployed sites (localhost is allowed for development).

## Build the Windows installer

From the project root after `npm install`:

```powershell
npm run build:win
```

The NSIS installer will be placed in `release`. The app requests camera/microphone permission through its Electron wrapper. Test the installer on the target Windows machine before submission.

## Before submission

1. Start the app and confirm the camera works.
2. Test all 21 labels with fresh gestures, not the same frames used for training.
3. Check that uncertain gestures show `NOT RECOGNIZED`.
4. Test text-to-sign demonstrations and speech for each language.
5. Test PWA installation from the HTTPS deployment.
6. Build and test the Windows installer if an EXE is required.

Do not claim all 21 gestures are accurate until they pass independent webcam testing.
