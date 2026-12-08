# CoffeeQuiz — a coffee recommendation app

CoffeeQuiz asks a series of questions about how you like your coffee, then
recommends a coffee to try — with a brief explanation of any jargon (body,
bitterness, brightness, roast) via the ⓘ buttons.

## Platforms

CoffeeQuiz was originally built for **macOS** as a native SwiftUI app. It is
not macOS-only anymore: the same V2 program is also being brought to
**Windows** and **Linux** with a shared C# + Avalonia codebase. The platform
ports do not add new quiz features, so they remain V2 rather than becoming a
new version.

- **macOS (original)** — native SwiftUI, on the `macos` branch, with separate
  Apple Silicon (`arm64`) and Intel (`x86_64`) DMG packages in Releases.
- **Windows** — C# + Avalonia, on the `Windows` branch.
- **Linux** — the same shared C# + Avalonia codebase, on the `Linux` branch.

## What's in here

The original macOS app:

- `CoffeeQuiz/CoffeeQuizApp.swift` — app entry point
- `CoffeeQuiz/ContentView.swift` — start screen, quiz flow, option rows, result screen
- `CoffeeQuiz/Models.swift` — the 7 questions, 29 coffees, and the scoring engine
- `CoffeeQuiz/Assets.xcassets` — app icon set + coffee-brown accent color
- `CoffeeQuiz/CoffeeQuiz.entitlements` — sandbox entitlements
- `CoffeeQuiz.xcodeproj/project.pbxproj` — the Xcode project file

The Windows/Linux port (on the `Windows` and `Linux` branches):

- `src/CoffeeQuiz/Models.cs` — the 7 questions, 29 coffees, and scoring engine
- `src/CoffeeQuiz/MainWindow.axaml` — the Avalonia window layout
- `src/CoffeeQuiz/MainWindow.axaml.cs` — start screen, quiz flow, and result screen

## How to run it

### macOS

1. Unzip this folder anywhere on your Mac.
2. Double-click `CoffeeQuiz.xcodeproj`.
3. Press **Cmd+R** to build and run.
4. Or (Easier Option) head to Releases and grab the DMG for your Mac:
   `CoffeeQuiz-arm64.dmg` for Apple Silicon or `CoffeeQuiz-x86_64.dmg` for
   Intel. The app is ad-hoc signed, so right-click it and choose Open on first
   launch.

### Windows

1. Check out the `Windows` branch.
2. Install the .NET SDK.
3. From the repository folder, run:

```powershell
dotnet run --project src/CoffeeQuiz
```

Dedicated Windows x64 and ARM64 packages will be published as a V2 release
for Windows.

### Linux

1. Check out the `Linux` branch.
2. Install the .NET SDK.
3. From the repository folder, run:

```sh
dotnet run --project src/CoffeeQuiz
```

Dedicated Linux x64 and ARM64 packages will be published as a V2 release for
Linux.

Notes:
- Deployment target is macOS 14.0, Swift 5.
- If Xcode asks about signing, go to the target's **Signing & Capabilities**
  tab and pick your Apple ID under Team. A free personal team works fine for
  running it on your own Mac.
- If Xcode complains about the project file for any reason, fallback:
  create a new macOS App project in Xcode named `CoffeeQuiz`, delete its
  default `ContentView.swift`, and drag in the three `.swift` files, the
  `Assets.xcassets` folder, and `CoffeeQuiz.entitlements` from this folder.

## How the recommendation works

Each coffee has scores for roast (light/medium/dark), body (light/medium/full),
bitterness, and brightness, plus whether it takes milk, which brewers it suits,
and whether it's regular or decaf. Your answers set the target for each one;
the coffee with the closest match wins, and the runner-up shows as "Also try".
Decaf answers only match decaf coffees.

## The questions

1. How do you take your coffee? (black / milk / milk & sugar / sweet & creamy)
2. What roast do you like? (light / medium / dark)
3. How much body do you want? (light / medium / full)
4. How do you feel about bitterness? (love it / a little / keep it smooth)
5. How bright should it be? (bright & fruity / balanced / low & mellow)
6. How are you brewing it? (espresso / drip / pour over / French press / pods)
7. Regular or decaf? (regular / decaf / half-caf)
