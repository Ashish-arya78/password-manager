import 'package:flutter/material.dart';

class IconHelper {
  static IconHelper? _helper;

  static IconHelper get sharedRef {
    _helper ??= IconHelper();
    return _helper!;
  }

  var webLogos = {
    "Spotify": "spotify.png",
    "Visual Studio": "visual-studio.png",
    "Share": "share.png",
    "Accenture": "accenture.png",
    "Taxes": "taxes.png",
    "Unity": "unity.png",
    "Telegram": "telegram.png",
    "Podcast": "podcast.png",
    "Bitcoin": "bitcoin.png",
    "Python": "python.png",
    "Website": "website.png",
    "Zoom": "zoom.png",
    "Instagram": "instagram.png",
    "Digi Locker": "digi_locker.png",
    "SBI": "sbi.jpg",
    "SBI ACCOUNT": "sbi.jpg",
    "SBI CARD": "sbi.jpg",
    "Electronics Arts": "electronics-arts.png",
    "VOTER": "nvsp.png",
    "Outlook": "outlook.png",
    "Github": "github.png",
    "IRCTC": "irctc.png",
    "VLC": "vlc.png",
    "Tinder": "tinder.png",
    "apple store": "app-store-1.png",
    "One Plus": "one-plus.png",
    "Android": "android.png",
    "Gmail": "gmail.png",
    "GMAIL": "gmail.png",
    "ibooks": "ibooks.png",
    "Airbnb": "airbnb.png",
    "Samsung": "samsung.png",
    "EPFO Portal": "epfo.png",
    "Icici": "icici.png",
    "ICICI DIRECT": "icici.png",
    "icici direct money": "icici.png",
    "Microsoft": "microsoft.png",
    "Steam": "steam.png",
    "Medium": "medium.png",
    "Behance": "behance.png",
    "Netflix": "netflix.png",
    "Apple": "apple.png",
    "icloud": "icloud.png",
    "Slack": "slack.png",
    "Twitter": "twitter.png",
    "Discord": "discord.png",
    "Linkedin": "linkedin.png",
    "React": "react.png",
    "Xbox": "xbox.png",
    "Dribbble": "dribbble.png",
    "Reddit": "reddit.png",
    "Twitch": "twitch.png",
    "Youtube": "youtube.png",
    "Photoshop": "photoshop.png",
    "Pinterest": "pinterest.png",
    "Facebook": "facebook.png",
    "Amazon": "amazon-pay.png",
    "Playstation": "playstation.png",
    "Paypal": "paypal.png",
    "Ubuntu": "ubuntu.png",
  };

  var categoryLogos = {
    "Banking": "bank.png",
    "Goverment": "indian_gov.png",
    "Coding": "coding.png",
    "Taxes": "taxes.png",
    "website": "world-wide-web.png",
    "Computer": "computer.png",
    "Social": "social-media",
    "house": "house.png",
    "Online Test": "online-test.png",
    "Credit": "credit.png",
    "Credit Card": "credit-card.png",
    "Education": "education.png",
  };

  AssetImage GetWebsiteIcon(String website, String category) {
    print(website + " - ");
    if (webLogos.containsKey(website)) {
      return AssetImage("images/logos/${webLogos[website]!}");
    } else if (categoryLogos.containsKey(category)) {
      return AssetImage("images/logos/${categoryLogos[category]!}");
    }
    return AssetImage("images/logos/world-wide-web.png");
  }
}
