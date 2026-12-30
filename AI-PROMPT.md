# Prompt: add these animations to my app

Working with an AI coding assistant? Paste the text below into it, from inside your project.

```text
Add looping exercise animations to this app.

Source: https://github.com/Kanjalex-dev/musclip-samples (five exercises, male and female).
1. Read musclip.json. Each entry has id, name_en, name_fr, muscle_en, muscle_fr, and a files object. Its keys look like "male-mp4-480" and "female-webp-380"; its values are file paths.
2. Copy the MP4 files and musclip.json into this project's assets. Use MP4 by default, and WebP only where a video cannot play.
3. Build one reusable component that plays a file: muted, looping, inline, no controls, square, white background. Start from the repository example when it fits: examples/web, examples/ios (SwiftUI) or examples/react-native (Expo).
4. Pause the animation when it is off screen, and do not autoplay when the user has asked for reduced motion.
5. Let the user choose the male or female model once, and remember the choice.
6. Find the files through musclip.json. Do not hard-code file names, so more exercises can be added later by replacing the JSON and the files.
7. Read LICENSE.md and tell me about anything in my project that would not respect it.

Show me the plan before you change files.
```

The full pack uses the same JSON structure, with more sizes: replace the files and the JSON, and your code keeps working. [See the 50 exercises](https://musclip.iedigital.fr/pack.html?ref=ai-prompt)
