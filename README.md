# CoffeeQuiz — a coffee recommendation Mac app

A SwiftUI macOS app that asks a series of questions about how you like your
coffee, then recommends a coffee to try — with a brief explanation of any
jargon (body, bitterness, brightness, roast) via the ⓘ buttons.

## What's in here

- `CoffeeQuiz/CoffeeQuizApp.swift` — app entry point
- `CoffeeQuiz/ContentView.swift` — start screen, quiz flow, option rows, result screen
- `CoffeeQuiz/Models.swift` — the 7 questions, 29 coffees, and the scoring engine
- `CoffeeQuiz/Assets.xcassets` — app icon set + coffee-brown accent color
- `CoffeeQuiz/CoffeeQuiz.entitlements` — sandbox entitlements
- `CoffeeQuiz.xcodeproj/project.pbxproj` — the Xcode project file

## How to run it

1. Unzip this folder anywhere on your Mac.
2. Double-click `CoffeeQuiz.xcodeproj`.
3. Press **Cmd+R** to build and run.
4. Or (Easier Option) head to releases and grab the DMG for your Mac: `CoffeeQuiz-arm64.dmg` for Apple Silicon, `CoffeeQuiz-x86_64.dmg` for Intel. The app is ad-hoc signed, so right-click it and choose Open on first launch.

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
