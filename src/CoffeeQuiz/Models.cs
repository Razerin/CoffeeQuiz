using System;
using System.Collections.Generic;
using System.Linq;

namespace CoffeeQuiz;

public record QuizOption(string Label, string? Detail, string? Info, string Tag);
public record Question(string Key, string Title, string? Info, List<QuizOption> Options);
public record Coffee(string Name, string Origin, int Roast, int Body, int Bitterness, int Brightness,
    bool MilkFriendly, List<string> Brews, string Caffeine, List<string> Notes, string Blurb, string BrewTip);

public static class CoffeeData
{
    public static readonly List<Question> Questions = new()
    {
        new("style", "How do you take your coffee?", null, new List<QuizOption>
        {
            new("Black", "Nothing added", null, "black"),
            new("With milk", "A splash of milk or cream", null, "milk"),
            new("Milk & sugar", "Sweetened up a little", null, "milk-sugar"),
            new("Sweet & creamy", "The full works", null, "sweet-creamy"),
        }),
        new("roast", "What roast do you like?", "Roast is how long the beans were roasted. Light roasts are brighter and more fruity. Dark roasts are bolder, smokier, and less acidic.", new List<QuizOption>
        {
            new("Light", "Bright, fruity, delicate", "Light roasts keep the bean's original flavors: floral, citrus, berry.", "1"),
            new("Medium", "Balanced, smooth", "Medium roasts balance brightness with caramel sweetness.", "2"),
            new("Dark", "Bold, smoky, rich", "Dark roasts taste roasty and chocolatey, with most of the brightness roasted away.", "3"),
        }),
        new("body", "How much body do you want?", "Body is how heavy the coffee feels in your mouth. Full body feels thick and coats your tongue, like whole milk. Light body feels delicate, more like tea.", new List<QuizOption>
        {
            new("Light", "Delicate, tea-like", "Light body feels thin and clean on the tongue.", "1"),
            new("Medium", "Round, smooth", "Medium body has a pleasant weight without feeling heavy.", "2"),
            new("Full", "Thick, syrupy, coats your mouth", "Full body feels heavy and rich, almost like drinking cream.", "3"),
        }),
        new("bitterness", "How do you feel about bitterness?", "Bitterness is that sharp, dark bite — like dark chocolate or strong black tea. Some people love it, some want it gone.", new List<QuizOption>
        {
            new("Love it", "Bring on the bite", null, "3"),
            new("A little is fine", "Some edge is good", null, "2"),
            new("Keep it smooth", "No harsh bite, please", null, "1"),
        }),
        new("brightness", "How bright should it be?", "Brightness (also called acidity) is the lively, tangy snap in coffee — think citrus or green apple. It's not sourness. It's what makes coffee taste alive.", new List<QuizOption>
        {
            new("Bright & fruity", "Lively, tangy, juicy", "High brightness tastes like citrus, berries, or stone fruit.", "3"),
            new("Balanced", "A little sparkle, nothing wild", null, "2"),
            new("Low & mellow", "Smooth, no tang", "Low brightness tastes round and mellow, mostly chocolate and nuts.", "1"),
        }),
        new("brew", "How are you brewing it?", null, new List<QuizOption>
        {
            new("Espresso machine", "Espresso shots", null, "espresso"),
            new("Drip machine", "Classic coffee maker", null, "drip"),
            new("Pour over", "V60, Chemex, that kind of thing", null, "pourover"),
            new("French press", "Full immersion", null, "frenchpress"),
            new("Pods", "K-Cup or similar", null, "pods"),
        }),
        new("caffeine", "Regular or decaf?", null, new List<QuizOption>
        {
            new("Regular", "Full caffeine", null, "regular"),
            new("Decaf", "All of the flavor, none of the buzz", null, "decaf"),
            new("Half-caf", "Best of both", null, "halfcaf"),
        }),
    };

    public static readonly List<Coffee> Coffees = new()
    {
        new("Ethiopian Yirgacheffe", "Yirgacheffe, Ethiopia", 1, 1, 1, 3, false,
            new List<string> { "pourover", "drip", "frenchpress" }, "regular",
            new List<string> { "Jasmine", "Bergamot", "Peach" },
            "Delicate, floral, and tea-like. The classic light roast for people who like their coffee bright.",
            "Pour over at 200°F brings out the florals. Skip the milk — it hides the good stuff."),
        new("Kenya AA", "Nyeri, Kenya", 1, 2, 2, 3, false,
            new List<string> { "pourover", "drip" }, "regular",
            new List<string> { "Blackcurrant", "Grapefruit", "Winey" },
            "Big, juicy brightness with a wine-like snap. For people who want their coffee to wake them up.",
            "Pour over, medium-fine grind. Drink it black to get the full blackcurrant hit."),
        new("Colombian Huila", "Huila, Colombia", 2, 2, 2, 2, true,
            new List<string> { "espresso", "drip", "pourover", "frenchpress", "pods" }, "regular",
            new List<string> { "Caramel", "Red apple", "Milk chocolate" },
            "The crowd-pleaser. Balanced and sweet, works black or with milk, in any brewer.",
            "Great in a drip machine or as a pour over. Takes milk really well."),
        new("Brazil Cerrado", "Cerrado, Brazil", 2, 2, 1, 1, true,
            new List<string> { "espresso", "drip", "pourover", "frenchpress", "pods" }, "regular",
            new List<string> { "Milk chocolate", "Hazelnut", "Smooth" },
            "Low acid, chocolatey, and smooth. The easy-drinking one for people who hate bitter coffee.",
            "Excellent as espresso with steamed milk — think homemade mocha without the syrup."),
        new("Sumatra Mandheling", "Gayo Highlands, Sumatra", 3, 3, 2, 1, true,
            new List<string> { "frenchpress", "drip", "espresso" }, "regular",
            new List<string> { "Dark chocolate", "Earthy", "Syrupy" },
            "Heavy, earthy, and syrupy. The full-body dark roast for people who want coffee that feels like a meal.",
            "French press is its home turf — coarse grind, 4 minutes, and it comes out thick and rich."),
        new("Guatemala Antigua", "Antigua Valley, Guatemala", 3, 3, 3, 1, true,
            new List<string> { "espresso", "frenchpress", "drip" }, "regular",
            new List<string> { "Cocoa", "Smoke", "Spice" },
            "Bold, smoky, and spicy with a real bitter bite. For people who like their coffee to fight back.",
            "Pull it as espresso — the smoke and spice turn into a proper dark-chocolate shot."),
        new("Espresso Blend", "Brazil + Colombia blend", 3, 3, 2, 1, true,
            new List<string> { "espresso", "drip", "frenchpress" }, "regular",
            new List<string> { "Dark chocolate", "Caramel", "Toasty" },
            "Built for milk drinks. Dark, sweet, and sturdy enough that a latte still tastes like coffee.",
            "Dial in a 1:2 shot (18g in, 36g out) and pour it over steamed milk."),
        new("Decaf Colombian", "Huila, Colombia (Swiss Water decaf)", 2, 2, 1, 2, true,
            new List<string> { "espresso", "drip", "pourover", "frenchpress", "pods" }, "decaf",
            new List<string> { "Chocolate", "Caramel", "Smooth" },
            "All of the flavor, none of the buzz. Swiss Water process, so no chemicals and no weird aftertaste.",
            "Brew it exactly like regular Colombian — same grind, same ratio, same result."),
        new("Decaf Sumatra", "Gayo Highlands, Sumatra (Swiss Water decaf)", 3, 3, 2, 1, true,
            new List<string> { "frenchpress", "drip", "espresso" }, "decaf",
            new List<string> { "Dark chocolate", "Earthy", "Smooth" },
            "The dark, heavy decaf. Same syrupy Sumatra character, none of the caffeine.",
            "French press, coarse grind — it comes out thick and chocolatey."),
        new("Costa Rica Tarrazú", "Tarrazú, Costa Rica", 2, 2, 1, 2, true,
            new List<string> { "espresso", "drip", "pourover", "frenchpress", "pods" }, "regular",
            new List<string> { "Honey", "Citrus", "Cocoa" },
            "Sweet and clean with a honeyed finish. The easy crowd-pleaser that still tastes like something.",
            "Pour over at 200°F. A splash of milk brings out the honey."),
        new("Ethiopia Sidamo", "Sidamo, Ethiopia", 1, 1, 1, 3, false,
            new List<string> { "pourover", "drip" }, "regular",
            new List<string> { "Blueberry", "Lemon", "Floral" },
            "The blueberry bomb. Light, juicy, and floral — the one that makes people say wait, coffee can taste like that?",
            "Pour over, medium-fine grind. Drink it black and let it cool a little — the blueberry shows up as it cools."),
        new("Rwanda Bourbon", "Rwanda", 1, 2, 1, 3, false,
            new List<string> { "pourover", "drip", "frenchpress" }, "regular",
            new List<string> { "Cherry", "Brown sugar", "Tea-like" },
            "Bright cherry sweetness over a tea-like body. Light roast character with a little more weight than the Ethiopians.",
            "Pour over or French press. Black is best — milk muddies the cherry."),
        new("Peru Cajamarca", "Cajamarca, Peru", 2, 2, 1, 2, true,
            new List<string> { "espresso", "drip", "pourover", "frenchpress", "pods" }, "regular",
            new List<string> { "Caramel", "Orange", "Cocoa" },
            "Sweet, mellow, and nutty with a little orange brightness. The quiet all-rounder.",
            "Great in a drip machine. Takes milk and sugar without losing its sweetness."),
        new("Mexico Chiapas", "Chiapas, Mexico", 2, 2, 1, 1, true,
            new List<string> { "espresso", "drip", "pourover", "frenchpress", "pods" }, "regular",
            new List<string> { "Milk chocolate", "Almond", "Smooth" },
            "Milk chocolate and almond, low acid, zero fuss. The comfort-food coffee.",
            "Drip or pour over. Lovely with milk — the chocolate notes get even rounder."),
        new("Honduras Marcala", "Marcala, Honduras", 2, 2, 2, 2, true,
            new List<string> { "espresso", "drip", "pourover", "frenchpress", "pods" }, "regular",
            new List<string> { "Toffee", "Red apple", "Cocoa" },
            "Toffee-sweet with a red-apple sparkle. Balanced in every direction, boring in none of them.",
            "Pour over shows off the apple. Espresso makes the toffee pop."),
        new("Tanzania Peaberry", "Kilimanjaro, Tanzania", 1, 2, 1, 3, false,
            new List<string> { "pourover", "drip" }, "regular",
            new List<string> { "Blackcurrant", "Apricot", "Winey" },
            "A single round bean instead of the usual pair — denser, sweeter, and brighter than the Kenya next to it.",
            "Pour over, medium grind. Black, obviously — this one deserves the spotlight."),
        new("Jamaica Blue Mountain", "Blue Mountains, Jamaica", 2, 2, 1, 1, true,
            new List<string> { "drip", "pourover", "frenchpress" }, "regular",
            new List<string> { "Smooth", "Mild", "Cocoa" },
            "Famous for being almost impossibly smooth. Mild, clean, and refined — the luxury pick.",
            "Drip machine, fresh ground. Don't drown it in milk; it's too gentle for that."),
        new("Hawaii Kona", "Kona, Hawaii", 2, 2, 1, 2, true,
            new List<string> { "drip", "pourover", "frenchpress" }, "regular",
            new List<string> { "Nutty", "Buttery", "Smooth" },
            "Buttery and nutty with a soft sweetness. The mellow island coffee that costs a fortune for a reason.",
            "Pour over or drip. A touch of cream makes the buttery notes even richer."),
        new("Yemen Mocha", "Yemen", 2, 3, 2, 2, true,
            new List<string> { "drip", "frenchpress", "pourover" }, "regular",
            new List<string> { "Dried fruit", "Cocoa", "Winey" },
            "The original mocha. Wild, fruity, and winey with a heavy body — coffee the way it tasted centuries ago.",
            "French press, coarse grind. Expect something funky and fruity, not clean — that's the point."),
        new("Monsoon Malabar", "Malabar Coast, India", 2, 3, 1, 1, true,
            new List<string> { "frenchpress", "drip", "espresso" }, "regular",
            new List<string> { "Earthy", "Spicy", "Low acid" },
            "Beans aged in monsoon winds until they're swollen and mellow. Heavy, earthy, and almost no acid at all.",
            "French press is its home. If acid bothers your stomach, start here."),
        new("Italian Roast", "Blended dark roast", 3, 3, 3, 1, true,
            new List<string> { "espresso", "drip", "frenchpress" }, "regular",
            new List<string> { "Smoky", "Dark chocolate", "Charred" },
            "Roasted until it smokes. The darkest of the dark — for people who want coffee to taste like a campfire in the best way.",
            "Espresso, or a moka pot. Milk tames the char into dark chocolate."),
        new("French Roast", "Blended dark roast", 3, 2, 3, 1, true,
            new List<string> { "espresso", "drip", "frenchpress", "pods" }, "regular",
            new List<string> { "Smoky", "Bold", "Bittersweet" },
            "Bold and bittersweet with a smoky edge. The classic dark roast that built a thousand diners.",
            "Drip machine with a little extra coffee per cup. Milk and sugar turn it into a proper diner cup."),
        new("Vienna Roast", "Blended dark roast", 3, 2, 2, 1, true,
            new List<string> { "espresso", "drip", "pourover", "frenchpress", "pods" }, "regular",
            new List<string> { "Toasty", "Caramel", "Smooth" },
            "Dark but not burnt — toasty caramel sweetness with the brightness roasted off. The dark roast for people who don't love dark roasts.",
            "Pour over or drip. Surprisingly good black for a dark roast."),
        new("Cold Brew Blend", "Brazil + Sumatra blend", 2, 3, 1, 1, true,
            new List<string> { "drip", "frenchpress", "pods" }, "regular",
            new List<string> { "Chocolate", "Smooth", "Low acid" },
            "Built to go smooth and chocolatey over ice. Heavy body, almost no bite, made for hot afternoons.",
            "Coarse grind, cold water, 12–16 hours in a French press. Strain, pour over ice, done."),
        new("Breakfast Blend", "Central + South America blend", 1, 2, 1, 2, true,
            new List<string> { "espresso", "drip", "pourover", "frenchpress", "pods" }, "regular",
            new List<string> { "Bright", "Smooth", "Citrus" },
            "Light, bright, and easy — the morning cup that wakes you up without punching you in the face.",
            "Drip machine, first thing in the morning. A splash of milk if you want it softer."),
        new("House Blend", "Colombia + Brazil blend", 2, 2, 2, 2, true,
            new List<string> { "espresso", "drip", "pourover", "frenchpress", "pods" }, "regular",
            new List<string> { "Balanced", "Nutty", "Cocoa" },
            "The safe bet that isn't boring. Balanced, nutty, and chocolatey — the coffee-shop house cup, done right.",
            "Literally any brewer you own. This one doesn't have a wrong way to make it."),
        new("Half-Caf Blend", "Colombia blend, half decaf", 2, 2, 1, 2, true,
            new List<string> { "espresso", "drip", "pourover", "frenchpress", "pods" }, "halfcaf",
            new List<string> { "Smooth", "Chocolate", "Mellow" },
            "Half the caffeine, all of the flavor. For the second cup of the day when you still want to sleep tonight.",
            "Brew it like regular Colombian. Nobody will know the difference."),
        new("Decaf Ethiopia", "Sidamo, Ethiopia (Swiss Water decaf)", 1, 1, 1, 3, false,
            new List<string> { "pourover", "drip" }, "decaf",
            new List<string> { "Floral", "Peach", "Tea-like" },
            "The bright, floral decaf. All the jasmine and peach of a light Ethiopian, none of the 2am regrets.",
            "Pour over, medium-fine grind. Black — the florals disappear under milk."),
        new("Decaf French Roast", "Blended dark roast (Swiss Water decaf)", 3, 2, 2, 1, true,
            new List<string> { "espresso", "drip", "frenchpress", "pods" }, "decaf",
            new List<string> { "Smoky", "Cocoa", "Smooth" },
            "The dark, smoky decaf. Bold enough for milk, smooth enough for a late-night cup.",
            "Drip or French press. Great as an after-dinner cup with a little cream."),
    };

    public static (Coffee Top, Coffee RunnerUp) Recommend(Dictionary<string, string> answers)
    {
        int Get(string key, int fallback) =>
            answers.TryGetValue(key, out var v) && int.TryParse(v, out var n) ? n : fallback;

        var wantRoast = Get("roast", 2);
        var wantBody = Get("body", 2);
        var wantBitterness = Get("bitterness", 2);
        var wantBrightness = Get("brightness", 2);
        var wantBrew = answers.GetValueOrDefault("brew", "drip");
        var caffeine = answers.GetValueOrDefault("caffeine", "regular");
        var style = answers.GetValueOrDefault("style", "black");
        var wantMilk = style != "black";

        var ranked = Coffees
            .Select(coffee =>
            {
                // Hard caffeine filter: decaf people only get decaf, regular people never get decaf.
                if (caffeine == "decaf" && coffee.Caffeine != "decaf") return (coffee, -100);
                if (caffeine != "decaf" && coffee.Caffeine == "decaf") return (coffee, -100);
                var score = 0;
                score += 3 - Math.Abs(wantRoast - coffee.Roast);
                score += 3 - Math.Abs(wantBody - coffee.Body);
                score += 3 - Math.Abs(wantBitterness - coffee.Bitterness);
                score += 3 - Math.Abs(wantBrightness - coffee.Brightness);
                if (wantMilk == coffee.MilkFriendly) score += 2;
                if (coffee.Brews.Contains(wantBrew)) score += 2;
                return (coffee, score);
            })
            .OrderByDescending(x => x.Item2)
            .ToList();

        return (ranked[0].coffee, ranked[1].coffee);
    }
}
