import Foundation

// MARK: - Quiz data

struct QuizOption: Identifiable {
    let id = UUID()
    let label: String
    let detail: String?
    let info: String?
    let tag: String
}

struct Question: Identifiable {
    let id = UUID()
    let key: String
    let title: String
    let info: String?
    let options: [QuizOption]
}

struct Coffee: Identifiable {
    let id = UUID()
    let name: String
    let origin: String
    let roast: Int        // 1 = light, 2 = medium, 3 = dark
    let body: Int         // 1 = light, 2 = medium, 3 = full
    let bitterness: Int   // 1 = smooth, 2 = some bite, 3 = bold
    let brightness: Int   // 1 = mellow, 2 = balanced, 3 = bright
    let milkFriendly: Bool
    let brews: [String]   // "espresso", "drip", "pourover", "frenchpress", "pods"
    let caffeine: String  // "regular", "decaf"
    let notes: [String]
    let blurb: String
    let brewTip: String
}

enum CoffeeData {
    static let questions: [Question] = [
        Question(
            key: "style",
            title: "How do you take your coffee?",
            info: nil,
            options: [
                QuizOption(label: "Black", detail: "Nothing added", info: nil, tag: "black"),
                QuizOption(label: "With milk", detail: "A splash of milk or cream", info: nil, tag: "milk"),
                QuizOption(label: "Milk & sugar", detail: "Sweetened up a little", info: nil, tag: "milk-sugar"),
                QuizOption(label: "Sweet & creamy", detail: "The full works", info: nil, tag: "sweet-creamy")
            ]
        ),
        Question(
            key: "roast",
            title: "What roast do you like?",
            info: "Roast is how long the beans were roasted. Light roasts are brighter and more fruity. Dark roasts are bolder, smokier, and less acidic.",
            options: [
                QuizOption(label: "Light", detail: "Bright, fruity, delicate", info: "Light roasts keep the bean's original flavors: floral, citrus, berry.", tag: "1"),
                QuizOption(label: "Medium", detail: "Balanced, smooth", info: "Medium roasts balance brightness with caramel sweetness.", tag: "2"),
                QuizOption(label: "Dark", detail: "Bold, smoky, rich", info: "Dark roasts taste roasty and chocolatey, with most of the brightness roasted away.", tag: "3")
            ]
        ),
        Question(
            key: "body",
            title: "How much body do you want?",
            info: "Body is how heavy the coffee feels in your mouth. Full body feels thick and coats your tongue, like whole milk. Light body feels delicate, more like tea.",
            options: [
                QuizOption(label: "Light", detail: "Delicate, tea-like", info: "Light body feels thin and clean on the tongue.", tag: "1"),
                QuizOption(label: "Medium", detail: "Round, smooth", info: "Medium body has a pleasant weight without feeling heavy.", tag: "2"),
                QuizOption(label: "Full", detail: "Thick, syrupy, coats your mouth", info: "Full body feels heavy and rich, almost like drinking cream.", tag: "3")
            ]
        ),
        Question(
            key: "bitterness",
            title: "How do you feel about bitterness?",
            info: "Bitterness is that sharp, dark bite — like dark chocolate or strong black tea. Some people love it, some want it gone.",
            options: [
                QuizOption(label: "Love it", detail: "Bring on the bite", info: nil, tag: "3"),
                QuizOption(label: "A little is fine", detail: "Some edge is good", info: nil, tag: "2"),
                QuizOption(label: "Keep it smooth", detail: "No harsh bite, please", info: nil, tag: "1")
            ]
        ),
        Question(
            key: "brightness",
            title: "How bright should it be?",
            info: "Brightness (also called acidity) is the lively, tangy snap in coffee — think citrus or green apple. It's not sourness. It's what makes coffee taste alive.",
            options: [
                QuizOption(label: "Bright & fruity", detail: "Lively, tangy, juicy", info: "High brightness tastes like citrus, berries, or stone fruit.", tag: "3"),
                QuizOption(label: "Balanced", detail: "A little sparkle, nothing wild", info: nil, tag: "2"),
                QuizOption(label: "Low & mellow", detail: "Smooth, no tang", info: "Low brightness tastes round and mellow, mostly chocolate and nuts.", tag: "1")
            ]
        ),
        Question(
            key: "brew",
            title: "How are you brewing it?",
            info: nil,
            options: [
                QuizOption(label: "Espresso machine", detail: "Espresso shots", info: nil, tag: "espresso"),
                QuizOption(label: "Drip machine", detail: "Classic coffee maker", info: nil, tag: "drip"),
                QuizOption(label: "Pour over", detail: "V60, Chemex, that kind of thing", info: nil, tag: "pourover"),
                QuizOption(label: "French press", detail: "Full immersion", info: nil, tag: "frenchpress"),
                QuizOption(label: "Pods", detail: "K-Cup or similar", info: nil, tag: "pods")
            ]
        ),
        Question(
            key: "caffeine",
            title: "Regular or decaf?",
            info: nil,
            options: [
                QuizOption(label: "Regular", detail: "Full caffeine", info: nil, tag: "regular"),
                QuizOption(label: "Decaf", detail: "All of the flavor, none of the buzz", info: nil, tag: "decaf"),
                QuizOption(label: "Half-caf", detail: "Best of both", info: nil, tag: "halfcaf")
            ]
        )
    ]

    static let coffees: [Coffee] = [
        Coffee(
            name: "Ethiopian Yirgacheffe", origin: "Yirgacheffe, Ethiopia",
            roast: 1, body: 1, bitterness: 1, brightness: 3,
            milkFriendly: false, brews: ["pourover", "drip", "frenchpress"], caffeine: "regular",
            notes: ["Jasmine", "Bergamot", "Peach"],
            blurb: "Delicate, floral, and tea-like. The classic light roast for people who like their coffee bright.",
            brewTip: "Pour over at 200°F brings out the florals. Skip the milk — it hides the good stuff."
        ),
        Coffee(
            name: "Kenya AA", origin: "Nyeri, Kenya",
            roast: 1, body: 2, bitterness: 2, brightness: 3,
            milkFriendly: false, brews: ["pourover", "drip"], caffeine: "regular",
            notes: ["Blackcurrant", "Grapefruit", "Winey"],
            blurb: "Big, juicy brightness with a wine-like snap. For people who want their coffee to wake them up.",
            brewTip: "Pour over, medium-fine grind. Drink it black to get the full blackcurrant hit."
        ),
        Coffee(
            name: "Colombian Huila", origin: "Huila, Colombia",
            roast: 2, body: 2, bitterness: 2, brightness: 2,
            milkFriendly: true, brews: ["espresso", "drip", "pourover", "frenchpress", "pods"], caffeine: "regular",
            notes: ["Caramel", "Red apple", "Milk chocolate"],
            blurb: "The crowd-pleaser. Balanced and sweet, works black or with milk, in any brewer.",
            brewTip: "Great in a drip machine or as a pour over. Takes milk really well."
        ),
        Coffee(
            name: "Brazil Cerrado", origin: "Cerrado, Brazil",
            roast: 2, body: 2, bitterness: 1, brightness: 1,
            milkFriendly: true, brews: ["espresso", "drip", "pourover", "frenchpress", "pods"], caffeine: "regular",
            notes: ["Milk chocolate", "Hazelnut", "Smooth"],
            blurb: "Low acid, chocolatey, and smooth. The easy-drinking one for people who hate bitter coffee.",
            brewTip: "Excellent as espresso with steamed milk — think homemade mocha without the syrup."
        ),
        Coffee(
            name: "Sumatra Mandheling", origin: "Gayo Highlands, Sumatra",
            roast: 3, body: 3, bitterness: 2, brightness: 1,
            milkFriendly: true, brews: ["frenchpress", "drip", "espresso"], caffeine: "regular",
            notes: ["Dark chocolate", "Earthy", "Syrupy"],
            blurb: "Heavy, earthy, and syrupy. The full-body dark roast for people who want coffee that feels like a meal.",
            brewTip: "French press is its home turf — coarse grind, 4 minutes, and it comes out thick and rich."
        ),
        Coffee(
            name: "Guatemala Antigua", origin: "Antigua Valley, Guatemala",
            roast: 3, body: 3, bitterness: 3, brightness: 1,
            milkFriendly: true, brews: ["espresso", "frenchpress", "drip"], caffeine: "regular",
            notes: ["Cocoa", "Smoke", "Spice"],
            blurb: "Bold, smoky, and spicy with a real bitter bite. For people who like their coffee to fight back.",
            brewTip: "Pull it as espresso — the smoke and spice turn into a proper dark-chocolate shot."
        ),
        Coffee(
            name: "Espresso Blend", origin: "Brazil + Colombia blend",
            roast: 3, body: 3, bitterness: 2, brightness: 1,
            milkFriendly: true, brews: ["espresso", "drip", "frenchpress"], caffeine: "regular",
            notes: ["Dark chocolate", "Caramel", "Toasty"],
            blurb: "Built for milk drinks. Dark, sweet, and sturdy enough that a latte still tastes like coffee.",
            brewTip: "Dial in a 1:2 shot (18g in, 36g out) and pour it over steamed milk."
        ),
        Coffee(
            name: "Decaf Colombian", origin: "Huila, Colombia (Swiss Water decaf)",
            roast: 2, body: 2, bitterness: 1, brightness: 2,
            milkFriendly: true, brews: ["espresso", "drip", "pourover", "frenchpress", "pods"], caffeine: "decaf",
            notes: ["Chocolate", "Caramel", "Smooth"],
            blurb: "All of the flavor, none of the buzz. Swiss Water process, so no chemicals and no weird aftertaste.",
            brewTip: "Brew it exactly like regular Colombian — same grind, same ratio, same result."
        ),
        Coffee(
            name: "Decaf Sumatra", origin: "Gayo Highlands, Sumatra (Swiss Water decaf)",
            roast: 3, body: 3, bitterness: 2, brightness: 1,
            milkFriendly: true, brews: ["frenchpress", "drip", "espresso"], caffeine: "decaf",
            notes: ["Dark chocolate", "Earthy", "Smooth"],
            blurb: "The dark, heavy decaf. Same syrupy Sumatra character, none of the caffeine.",
            brewTip: "French press, coarse grind — it comes out thick and chocolatey."
        ),
        Coffee(
            name: "Costa Rica Tarrazú", origin: "Tarrazú, Costa Rica",
            roast: 2, body: 2, bitterness: 1, brightness: 2,
            milkFriendly: true, brews: ["espresso", "drip", "pourover", "frenchpress", "pods"], caffeine: "regular",
            notes: ["Honey", "Citrus", "Cocoa"],
            blurb: "Sweet and clean with a honeyed finish. The easy crowd-pleaser that still tastes like something.",
            brewTip: "Pour over at 200°F. A splash of milk brings out the honey."
        ),
        Coffee(
            name: "Ethiopia Sidamo", origin: "Sidamo, Ethiopia",
            roast: 1, body: 1, bitterness: 1, brightness: 3,
            milkFriendly: false, brews: ["pourover", "drip"], caffeine: "regular",
            notes: ["Blueberry", "Lemon", "Floral"],
            blurb: "The blueberry bomb. Light, juicy, and floral — the one that makes people say wait, coffee can taste like that?",
            brewTip: "Pour over, medium-fine grind. Drink it black and let it cool a little — the blueberry shows up as it cools."
        ),
        Coffee(
            name: "Rwanda Bourbon", origin: "Rwanda",
            roast: 1, body: 2, bitterness: 1, brightness: 3,
            milkFriendly: false, brews: ["pourover", "drip", "frenchpress"], caffeine: "regular",
            notes: ["Cherry", "Brown sugar", "Tea-like"],
            blurb: "Bright cherry sweetness over a tea-like body. Light roast character with a little more weight than the Ethiopians.",
            brewTip: "Pour over or French press. Black is best — milk muddies the cherry."
        ),
        Coffee(
            name: "Peru Cajamarca", origin: "Cajamarca, Peru",
            roast: 2, body: 2, bitterness: 1, brightness: 2,
            milkFriendly: true, brews: ["espresso", "drip", "pourover", "frenchpress", "pods"], caffeine: "regular",
            notes: ["Caramel", "Orange", "Cocoa"],
            blurb: "Sweet, mellow, and nutty with a little orange brightness. The quiet all-rounder.",
            brewTip: "Great in a drip machine. Takes milk and sugar without losing its sweetness."
        ),
        Coffee(
            name: "Mexico Chiapas", origin: "Chiapas, Mexico",
            roast: 2, body: 2, bitterness: 1, brightness: 1,
            milkFriendly: true, brews: ["espresso", "drip", "pourover", "frenchpress", "pods"], caffeine: "regular",
            notes: ["Milk chocolate", "Almond", "Smooth"],
            blurb: "Milk chocolate and almond, low acid, zero fuss. The comfort-food coffee.",
            brewTip: "Drip or pour over. Lovely with milk — the chocolate notes get even rounder."
        ),
        Coffee(
            name: "Honduras Marcala", origin: "Marcala, Honduras",
            roast: 2, body: 2, bitterness: 2, brightness: 2,
            milkFriendly: true, brews: ["espresso", "drip", "pourover", "frenchpress", "pods"], caffeine: "regular",
            notes: ["Toffee", "Red apple", "Cocoa"],
            blurb: "Toffee-sweet with a red-apple sparkle. Balanced in every direction, boring in none of them.",
            brewTip: "Pour over shows off the apple. Espresso makes the toffee pop."
        ),
        Coffee(
            name: "Tanzania Peaberry", origin: "Kilimanjaro, Tanzania",
            roast: 1, body: 2, bitterness: 1, brightness: 3,
            milkFriendly: false, brews: ["pourover", "drip"], caffeine: "regular",
            notes: ["Blackcurrant", "Apricot", "Winey"],
            blurb: "A single round bean instead of the usual pair — denser, sweeter, and brighter than the Kenya next to it.",
            brewTip: "Pour over, medium grind. Black, obviously — this one deserves the spotlight."
        ),
        Coffee(
            name: "Jamaica Blue Mountain", origin: "Blue Mountains, Jamaica",
            roast: 2, body: 2, bitterness: 1, brightness: 1,
            milkFriendly: true, brews: ["drip", "pourover", "frenchpress"], caffeine: "regular",
            notes: ["Smooth", "Mild", "Cocoa"],
            blurb: "Famous for being almost impossibly smooth. Mild, clean, and refined — the luxury pick.",
            brewTip: "Drip machine, fresh ground. Don't drown it in milk; it's too gentle for that."
        ),
        Coffee(
            name: "Hawaii Kona", origin: "Kona, Hawaii",
            roast: 2, body: 2, bitterness: 1, brightness: 2,
            milkFriendly: true, brews: ["drip", "pourover", "frenchpress"], caffeine: "regular",
            notes: ["Nutty", "Buttery", "Smooth"],
            blurb: "Buttery and nutty with a soft sweetness. The mellow island coffee that costs a fortune for a reason.",
            brewTip: "Pour over or drip. A touch of cream makes the buttery notes even richer."
        ),
        Coffee(
            name: "Yemen Mocha", origin: "Yemen",
            roast: 2, body: 3, bitterness: 2, brightness: 2,
            milkFriendly: true, brews: ["drip", "frenchpress", "pourover"], caffeine: "regular",
            notes: ["Dried fruit", "Cocoa", "Winey"],
            blurb: "The original mocha. Wild, fruity, and winey with a heavy body — coffee the way it tasted centuries ago.",
            brewTip: "French press, coarse grind. Expect something funky and fruity, not clean — that's the point."
        ),
        Coffee(
            name: "Monsoon Malabar", origin: "Malabar Coast, India",
            roast: 2, body: 3, bitterness: 1, brightness: 1,
            milkFriendly: true, brews: ["frenchpress", "drip", "espresso"], caffeine: "regular",
            notes: ["Earthy", "Spicy", "Low acid"],
            blurb: "Beans aged in monsoon winds until they're swollen and mellow. Heavy, earthy, and almost no acid at all.",
            brewTip: "French press is its home. If acid bothers your stomach, start here."
        ),
        Coffee(
            name: "Italian Roast", origin: "Blended dark roast",
            roast: 3, body: 3, bitterness: 3, brightness: 1,
            milkFriendly: true, brews: ["espresso", "drip", "frenchpress"], caffeine: "regular",
            notes: ["Smoky", "Dark chocolate", "Charred"],
            blurb: "Roasted until it smokes. The darkest of the dark — for people who want coffee to taste like a campfire in the best way.",
            brewTip: "Espresso, or a moka pot. Milk tames the char into dark chocolate."
        ),
        Coffee(
            name: "French Roast", origin: "Blended dark roast",
            roast: 3, body: 2, bitterness: 3, brightness: 1,
            milkFriendly: true, brews: ["espresso", "drip", "frenchpress", "pods"], caffeine: "regular",
            notes: ["Smoky", "Bold", "Bittersweet"],
            blurb: "Bold and bittersweet with a smoky edge. The classic dark roast that built a thousand diners.",
            brewTip: "Drip machine with a little extra coffee per cup. Milk and sugar turn it into a proper diner cup."
        ),
        Coffee(
            name: "Vienna Roast", origin: "Blended dark roast",
            roast: 3, body: 2, bitterness: 2, brightness: 1,
            milkFriendly: true, brews: ["espresso", "drip", "pourover", "frenchpress", "pods"], caffeine: "regular",
            notes: ["Toasty", "Caramel", "Smooth"],
            blurb: "Dark but not burnt — toasty caramel sweetness with the brightness roasted off. The dark roast for people who don't love dark roasts.",
            brewTip: "Pour over or drip. Surprisingly good black for a dark roast."
        ),
        Coffee(
            name: "Cold Brew Blend", origin: "Brazil + Sumatra blend",
            roast: 2, body: 3, bitterness: 1, brightness: 1,
            milkFriendly: true, brews: ["drip", "frenchpress", "pods"], caffeine: "regular",
            notes: ["Chocolate", "Smooth", "Low acid"],
            blurb: "Built to go smooth and chocolatey over ice. Heavy body, almost no bite, made for hot afternoons.",
            brewTip: "Coarse grind, cold water, 12–16 hours in a French press. Strain, pour over ice, done."
        ),
        Coffee(
            name: "Breakfast Blend", origin: "Central + South America blend",
            roast: 1, body: 2, bitterness: 1, brightness: 2,
            milkFriendly: true, brews: ["espresso", "drip", "pourover", "frenchpress", "pods"], caffeine: "regular",
            notes: ["Bright", "Smooth", "Citrus"],
            blurb: "Light, bright, and easy — the morning cup that wakes you up without punching you in the face.",
            brewTip: "Drip machine, first thing in the morning. A splash of milk if you want it softer."
        ),
        Coffee(
            name: "House Blend", origin: "Colombia + Brazil blend",
            roast: 2, body: 2, bitterness: 2, brightness: 2,
            milkFriendly: true, brews: ["espresso", "drip", "pourover", "frenchpress", "pods"], caffeine: "regular",
            notes: ["Balanced", "Nutty", "Cocoa"],
            blurb: "The safe bet that isn't boring. Balanced, nutty, and chocolatey — the coffee-shop house cup, done right.",
            brewTip: "Literally any brewer you own. This one doesn't have a wrong way to make it."
        ),
        Coffee(
            name: "Half-Caf Blend", origin: "Colombia blend, half decaf",
            roast: 2, body: 2, bitterness: 1, brightness: 2,
            milkFriendly: true, brews: ["espresso", "drip", "pourover", "frenchpress", "pods"], caffeine: "halfcaf",
            notes: ["Smooth", "Chocolate", "Mellow"],
            blurb: "Half the caffeine, all of the flavor. For the second cup of the day when you still want to sleep tonight.",
            brewTip: "Brew it like regular Colombian. Nobody will know the difference."
        ),
        Coffee(
            name: "Decaf Ethiopia", origin: "Sidamo, Ethiopia (Swiss Water decaf)",
            roast: 1, body: 1, bitterness: 1, brightness: 3,
            milkFriendly: false, brews: ["pourover", "drip"], caffeine: "decaf",
            notes: ["Floral", "Peach", "Tea-like"],
            blurb: "The bright, floral decaf. All the jasmine and peach of a light Ethiopian, none of the 2am regrets.",
            brewTip: "Pour over, medium-fine grind. Black — the florals disappear under milk."
        ),
        Coffee(
            name: "Decaf French Roast", origin: "Blended dark roast (Swiss Water decaf)",
            roast: 3, body: 2, bitterness: 2, brightness: 1,
            milkFriendly: true, brews: ["espresso", "drip", "frenchpress", "pods"], caffeine: "decaf",
            notes: ["Smoky", "Cocoa", "Smooth"],
            blurb: "The dark, smoky decaf. Bold enough for milk, smooth enough for a late-night cup.",
            brewTip: "Drip or French press. Great as an after-dinner cup with a little cream."
        )
    ]

    // MARK: - Recommendation engine

    static func recommend(answers: [String: String]) -> (top: Coffee, runnerUp: Coffee) {
        let wantRoast = Int(answers["roast"] ?? "2") ?? 2
        let wantBody = Int(answers["body"] ?? "2") ?? 2
        let wantBitterness = Int(answers["bitterness"] ?? "2") ?? 2
        let wantBrightness = Int(answers["brightness"] ?? "2") ?? 2
        let wantBrew = answers["brew"] ?? "drip"
        let caffeine = answers["caffeine"] ?? "regular"
        let style = answers["style"] ?? "black"
        let wantMilk = style != "black"

        let scored = coffees.map { coffee -> (Coffee, Int) in
            // Hard caffeine filter: decaf people only get decaf, regular people never get decaf.
            if caffeine == "decaf" && coffee.caffeine != "decaf" { return (coffee, -100) }
            if caffeine != "decaf" && coffee.caffeine == "decaf" { return (coffee, -100) }
            var score = 0
            score += 3 - abs(wantRoast - coffee.roast)
            score += 3 - abs(wantBody - coffee.body)
            score += 3 - abs(wantBitterness - coffee.bitterness)
            score += 3 - abs(wantBrightness - coffee.brightness)
            if wantMilk == coffee.milkFriendly { score += 2 }
            if coffee.brews.contains(wantBrew) { score += 2 }
            return (coffee, score)
        }
        let ranked = scored.sorted { $0.1 > $1.1 }
        return (ranked[0].0, ranked[1].0)
    }
}
