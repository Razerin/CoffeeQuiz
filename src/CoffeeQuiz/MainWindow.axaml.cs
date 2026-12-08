using System.Collections.Generic;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Media;

namespace CoffeeQuiz;

public partial class MainWindow : Window
{
    private int _step;
    private readonly Dictionary<string, string> _answers = new();
    private string? _picked;

    public MainWindow()
    {
        InitializeComponent();
        ShowStart();
    }

    // MARK: - Helpers

    private static TextBlock Text(string text, double size = 14, bool bold = false, bool secondary = false) =>
        new()
        {
            Text = text,
            FontSize = size,
            FontWeight = bold ? FontWeight.Bold : FontWeight.Normal,
            Opacity = secondary ? 0.65 : 1.0,
            TextWrapping = TextWrapping.Wrap,
        };

    private static Button InfoButton(string info)
    {
        var button = new Button { Content = "ⓘ", Padding = new Thickness(4, 0) };
        button.Flyout = new Flyout
        {
            Content = new TextBlock { Text = info, TextWrapping = TextWrapping.Wrap, Width = 280 },
        };
        return button;
    }

    private static Border Chip(string text) =>
        new()
        {
            CornerRadius = new CornerRadius(10),
            Padding = new Thickness(8, 4),
            Background = new SolidColorBrush(Color.FromArgb(40, 128, 128, 128)),
            Child = Text(text, 12, bold: true),
        };

    private static WrapPanel ChipRow(IEnumerable<string> chips)
    {
        var panel = new WrapPanel { Orientation = Orientation.Horizontal };
        foreach (var chip in chips)
        {
            var border = Chip(chip);
            border.Margin = new Thickness(0, 0, 8, 8);
            panel.Children.Add(border);
        }
        return panel;
    }

    // MARK: - Start screen

    private void ShowStart()
    {
        Root.Children.Clear();
        Root.Children.Add(Text("☕", 48));
        Root.Children.Add(Text("Find your coffee", 32, bold: true));
        Root.Children.Add(Text(
            "Answer a few questions about how you like your coffee, and we'll match you with the one that fits — out of 29 coffees from around the world.",
            18, secondary: true));
        Root.Children.Add(Text("Here's how it works", 16, bold: true));
        Root.Children.Add(HowItWorksRow("1",
            "7 quick questions — roast, body, bitterness, brightness, how you take it, how you brew it, and regular or decaf."));
        Root.Children.Add(HowItWorksRow("2",
            "Tap the little ⓘ icons anywhere for a plain-English explanation of the coffee words."));
        Root.Children.Add(HowItWorksRow("3",
            "Get your match: tasting notes, why it fits you, and how to brew it — plus a runner-up to try next."));
        Root.Children.Add(Text(
            "Takes about a minute. No account, no internet — everything runs on your computer.",
            13, secondary: true));

        var start = new Button { Content = "Start the quiz", FontSize = 16, Padding = new Thickness(20, 10) };
        start.Classes.Add("accent");
        start.Click += (_, _) =>
        {
            _step = 0;
            _answers.Clear();
            _picked = null;
            ShowQuestion();
        };
        Root.Children.Add(start);
    }

    private static StackPanel HowItWorksRow(string number, string text)
    {
        var row = new StackPanel { Orientation = Orientation.Horizontal, Spacing = 12 };
        row.Children.Add(Text(number, 16, bold: true));
        row.Children.Add(Text(text));
        return row;
    }

    // MARK: - Quiz step

    private void ShowQuestion()
    {
        var question = CoffeeData.Questions[_step];
        var isLast = _step == CoffeeData.Questions.Count - 1;

        Root.Children.Clear();

        var header = new DockPanel();
        var counter = Text($"Question {_step + 1} of {CoffeeData.Questions.Count}", 13, secondary: true);
        DockPanel.SetDock(counter, Dock.Right);
        header.Children.Add(counter);
        header.Children.Add(Text("Find your coffee", 32, bold: true));
        Root.Children.Add(header);

        Root.Children.Add(new ProgressBar
        {
            Minimum = 0,
            Maximum = CoffeeData.Questions.Count,
            Value = _step,
        });

        var titleRow = new StackPanel { Orientation = Orientation.Horizontal, Spacing = 6 };
        titleRow.Children.Add(Text(question.Title, 22, bold: true));
        if (question.Info is not null)
            titleRow.Children.Add(InfoButton(question.Info));
        Root.Children.Add(titleRow);

        foreach (var option in question.Options)
            Root.Children.Add(OptionRow(option));

        var nav = new DockPanel();
        var back = new Button { Content = "Back", IsEnabled = _step > 0 };
        back.Click += (_, _) =>
        {
            if (_step == 0) return;
            _step--;
            _picked = _answers.GetValueOrDefault(CoffeeData.Questions[_step].Key);
            ShowQuestion();
        };
        DockPanel.SetDock(back, Dock.Left);
        nav.Children.Add(back);

        var next = new Button
        {
            Content = isLast ? "See my coffee" : "Next",
            IsEnabled = _picked is not null,
            HorizontalAlignment = HorizontalAlignment.Right,
        };
        next.Classes.Add("accent");
        next.Click += (_, _) =>
        {
            if (_picked is null) return;
            _answers[question.Key] = _picked;
            if (isLast)
            {
                ShowResult();
            }
            else
            {
                _step++;
                _picked = _answers.GetValueOrDefault(CoffeeData.Questions[_step].Key);
                ShowQuestion();
            }
        };
        nav.Children.Add(next);
        Root.Children.Add(nav);
    }

    private StackPanel OptionRow(QuizOption option)
    {
        var selected = _picked == option.Tag;

        var labels = new StackPanel { Spacing = 2 };
        labels.Children.Add(Text(option.Label, 16, bold: true));
        if (option.Detail is not null)
            labels.Children.Add(Text(option.Detail, 13, secondary: true));

        var content = new StackPanel { Orientation = Orientation.Horizontal, Spacing = 12 };
        content.Children.Add(Text(selected ? "✓" : "○", 18));
        content.Children.Add(labels);

        var button = new Button
        {
            Content = content,
            HorizontalAlignment = HorizontalAlignment.Stretch,
            HorizontalContentAlignment = HorizontalAlignment.Left,
            Padding = new Thickness(12),
            BorderThickness = new Thickness(selected ? 2 : 1),
        };
        if (selected)
            button.Classes.Add("accent");
        button.Click += (_, _) =>
        {
            _picked = option.Tag;
            ShowQuestion();
        };

        var row = new StackPanel { Orientation = Orientation.Horizontal, Spacing = 8 };
        row.Children.Add(button);
        if (option.Info is not null)
            row.Children.Add(InfoButton(option.Info));
        return row;
    }

    // MARK: - Result

    private void ShowResult()
    {
        var (top, runnerUp) = CoffeeData.Recommend(_answers);

        Root.Children.Clear();
        Root.Children.Add(Text("Your coffee", 32, bold: true));
        Root.Children.Add(Text("Based on your answers, start here:", secondary: true));

        var card = new StackPanel { Spacing = 10 };
        card.Children.Add(Text(top.Name, 26, bold: true));
        card.Children.Add(Text(top.Origin, 13, secondary: true));
        card.Children.Add(ChipRow(new[]
        {
            $"{RoastName(top.Roast)} roast",
            $"{BodyName(top.Body)} body",
            top.Caffeine == "decaf" ? "Decaf" : "Regular",
        }));
        card.Children.Add(Text("Tasting notes", 16, bold: true));
        card.Children.Add(ChipRow(top.Notes));
        card.Children.Add(Text(top.Blurb));
        card.Children.Add(Text("Brew it like this", 16, bold: true));
        card.Children.Add(Text(top.BrewTip));

        Root.Children.Add(new Border
        {
            CornerRadius = new CornerRadius(12),
            Padding = new Thickness(16),
            Background = new SolidColorBrush(Color.FromArgb(28, 128, 128, 128)),
            Child = card,
        });

        Root.Children.Add(Text("Why this one", 16, bold: true));
        foreach (var line in WhyLines(top))
            Root.Children.Add(Text($"• {line}"));

        Root.Children.Add(Text($"Also try: {runnerUp.Name} — {runnerUp.Origin}", 13, secondary: true));

        var again = new Button { Content = "Take the quiz again", Padding = new Thickness(20, 10) };
        again.Classes.Add("accent");
        again.Click += (_, _) =>
        {
            _step = 0;
            _answers.Clear();
            _picked = null;
            ShowQuestion();
        };
        Root.Children.Add(again);

        var toStart = new Button { Content = "Back to start", Padding = new Thickness(20, 10) };
        toStart.Click += (_, _) =>
        {
            _step = 0;
            _answers.Clear();
            _picked = null;
            ShowStart();
        };
        Root.Children.Add(toStart);
    }

    private static string RoastName(int roast) => roast switch { 1 => "Light", 3 => "Dark", _ => "Medium" };

    private static string BodyName(int body) => body switch { 1 => "Light", 3 => "Full", _ => "Medium" };

    private List<string> WhyLines(Coffee top)
    {
        var lines = new List<string>();
        if (_answers.TryGetValue("roast", out var roast))
        {
            var want = roast switch { "1" => "light", "3" => "dark", _ => "medium" };
            lines.Add($"You picked a {want} roast, and this one is {RoastName(top.Roast).ToLowerInvariant()}.");
        }
        if (_answers.TryGetValue("body", out var body))
        {
            var want = body switch { "1" => "light", "3" => "full", _ => "medium" };
            lines.Add($"You wanted {want} body, and this one is {BodyName(top.Body).ToLowerInvariant()}.");
        }
        lines.Add(_answers.GetValueOrDefault("style") != "black"
            ? "You take it with milk, and this one holds up to milk instead of disappearing into it."
            : "You drink it black, and this one is good enough to stand on its own.");
        if (_answers.TryGetValue("brew", out var brew))
        {
            var brewLabel = brew switch
            {
                "espresso" => "an espresso machine",
                "drip" => "a drip machine",
                "pourover" => "a pour over",
                "frenchpress" => "a French press",
                "pods" => "pods",
                _ => "your brewer",
            };
            lines.Add($"It brews great in {brewLabel}.");
        }
        return lines;
    }
}
