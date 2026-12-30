# Exercise animations for fitness apps: 5 free samples

Five strength exercises as light, looping animations. Each one comes with a male and a female model in the same framing, and the working muscles in red.

| Barbell squat | Bench press | Pull-up | Romanian deadlift | Reverse lunge |
|---|---|---|---|---|
| ![Barbell squat](webp-380/barbell-squat-male-380.webp) | ![Bench press](webp-380/bench-press-female-380.webp) | ![Pull-up](webp-380/pull-up-male-380.webp) | ![Romanian deadlift](webp-380/romanian-deadlift-female-380.webp) | ![Reverse lunge](webp-380/reverse-lunge-male-380.webp) |

- **MP4, 480 px**: 45 to 120 KB per loop
- **Animated WebP, 380 px**: for places where a video tag is not allowed
- 2.8-second loop, 24 frames per second, no sound, white background
- `musclip.json` lists every exercise: name in English and French, muscle, file paths

## Web

```html
<video src="mp4-480/barbell-squat-male-480.mp4" autoplay muted loop playsinline></video>
```

[`examples/web`](examples/web/index.html) builds a small catalog from the JSON file.

## SwiftUI

Copy [`ExerciseLoop.swift`](examples/ios/ExerciseLoop.swift) into your project:

```swift
ExerciseLoop(url: Bundle.main.url(forResource: "barbell-squat-male-480", withExtension: "mp4")!)
    .aspectRatio(1, contentMode: .fit)
```

No controls, no sound. iOS 16 or later. [How it works, and why not a GIF](https://musclip.iedigital.fr/guides/swiftui-looping-animation.html?ref=github)

## React Native (Expo)

Install `expo-video`, copy [`ExerciseLoop.tsx`](examples/react-native/ExerciseLoop.tsx), then:

```tsx
<ExerciseLoop source={require('./assets/barbell-squat-male-480.mp4')} label="Barbell squat" />
```

[The full guide](https://musclip.iedigital.fr/guides/react-native-looping-animation.html?ref=github)

## With an AI coding assistant

Paste [this prompt](AI-PROMPT.md) into your assistant: it reads the JSON file and adds the five exercises to your project.

## License

Ship these five exercises in your own apps and websites, free or paid. Do not resell the files or turn them into another pack. [Full text](LICENSE.md)

## The full pack

50 exercises, male and female, up to 1080 px, with the same JSON file. One payment of €39, commercial license included: [musclip.iedigital.fr](https://musclip.iedigital.fr/pack.html?ref=github)

## How they are made

With the help of AI, then checked one by one for posture, equipment and muscles. If something looks wrong, open an issue.

**Which exercise is missing for your app?** Tell us in an issue: requests decide the next pack.
