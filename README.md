# Open dataset of 250 strength exercises, with images for 100 and 5 free animations

A clean exercise list for your workout app, in JSON and CSV. Free to use, paid apps included.

- **250 exercises as data**: name in English and French, primary and secondary muscles, equipment, level
- **Images for 100 of them**: each with a male and a female model in the same framing, working muscles in red (WebP, 300 px)
- **5 exercises as looping animations**: MP4 and animated WebP, male and female

| Dumbbell bench press | Leg press | Cable lateral raise | Pendlay row | Smith hip thrust | Kneeling cable crunch |
|---|---|---|---|---|---|
| ![dumbbell-bench-press](images-300/dumbbell-bench-press-female.webp) | ![leg-press](images-300/leg-press-male.webp) | ![cable-lateral-raise](images-300/cable-lateral-raise-female.webp) | ![pendlay-row](images-300/pendlay-row-male.webp) | ![smith-hip-thrust](images-300/smith-hip-thrust-female.webp) | ![kneeling-cable-crunch](images-300/kneeling-cable-crunch-male.webp) |

| Push-up | Band pull-apart | Bench dip | Mountain climber | Banded Pallof press | Bodyweight squat |
|---|---|---|---|---|---|
| ![push-up](images-300/push-up-male.webp) | ![band-pull-apart](images-300/band-pull-apart-female.webp) | ![bench-dip](images-300/bench-dip-male.webp) | ![mountain-climber](images-300/mountain-climber-female.webp) | ![banded-pallof-press](images-300/banded-pallof-press-male.webp) | ![bodyweight-squat](images-300/bodyweight-squat-female.webp) |

## The dataset

[`data/exercises.json`](data/exercises.json) · [`data/exercises.csv`](data/exercises.csv)

```json
{
  "id": "dumbbell-bench-press",
  "name_en": "Dumbbell bench press",
  "name_fr": "Développé couché haltères",
  "primary_muscles": ["Chest"],
  "secondary_muscles": ["Front delts", "Triceps"],
  "equipment": "Dumbbells",
  "level": "Beginner",
  "category": "Essential",
  "images": { "male": "images-300/dumbbell-bench-press-male.webp", "female": "images-300/dumbbell-bench-press-female.webp" }
}
```

```js
const list = await fetch('https://raw.githubusercontent.com/Kanjalex-dev/musclip-samples/main/data/exercises.json').then(r => r.json());
const home = list.filter(e => ['Bodyweight', 'Resistance band'].includes(e.equipment));
```

For a real app, copy the file into your project instead of loading it from GitHub.

Five categories of 50: Essential, Home, Dumbbells, Machines and cables, Barbell and advanced. The 100 Essential and Home exercises have images today. The other 150 are data only for now: no image, and an empty `images` field. The `animation` field says what exists: `available` or `planned`.

### The five packs

| Pack of 50 | Animations |
|---|---|
| Essential | [Available](https://musclip.iedigital.fr/pack.html?ref=github) |
| Home | [Available](https://musclip.iedigital.fr/home-pack.html?ref=github) |
| Dumbbells | By the end of February 2027 |
| Machines and cables | By the end of February 2027 |
| Barbell and advanced | By the end of February 2027 |

Packs come out one after the other, each as soon as it is finished and checked. Images are added here when a pack is released.

Muscles and levels are a practical guide written for app filters, not medical or coaching advice. Spotted a mistake? Open an issue.

## The free animations

| Barbell squat | Bench press | Pull-up | Romanian deadlift | Reverse lunge |
|---|---|---|---|---|
| ![Barbell squat](webp-380/barbell-squat-male-380.webp) | ![Bench press](webp-380/bench-press-female-380.webp) | ![Pull-up](webp-380/pull-up-male-380.webp) | ![Romanian deadlift](webp-380/romanian-deadlift-female-380.webp) | ![Reverse lunge](webp-380/reverse-lunge-male-380.webp) |

- **MP4, 480 px**: 45 to 120 KB per loop
- **Animated WebP, 380 px**: for places where a video tag is not allowed
- 2.8-second loop, 24 frames per second, no sound, white background
- `musclip.json` lists the five animated exercises: name in English and French, muscle, file paths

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

## Flutter

Run `flutter pub add video_player`, copy [`exercise_loop.dart`](examples/flutter/exercise_loop.dart), declare your MP4 folder in `pubspec.yaml`, then:

```dart
const ExerciseLoop(asset: 'assets/exercises/barbell-squat-male-480.mp4', label: 'Barbell squat')
```

[The full guide](https://musclip.iedigital.fr/guides/flutter-looping-animation.html?ref=github)

## With an AI coding assistant

Paste [this prompt](AI-PROMPT.md) into your assistant: it reads the JSON file and adds the five exercises to your project.

## License

**Data** (`data/`): MIT. **Images and animations**: ship them in your own apps and websites, free or paid, but do not resell the files or turn them into another pack. **Code**: free to use. [Full text](LICENSE.md)

## The full packs

50 exercises each, male and female, up to 1080 px, with the same kind of JSON file. €39 per pack, paid once, commercial license included: [Essential, for the gym](https://musclip.iedigital.fr/pack.html?ref=github) and [Home, bodyweight and bands](https://musclip.iedigital.fr/home-pack.html?ref=github)

## How they are made

With the help of AI, then checked one by one for posture, equipment and muscles. If something looks wrong, open an issue.

**Which exercise is missing for your app?** Tell us in an issue: requests decide the next pack.
