# Chris & Yolandie — Wedding Site

A responsive wedding invitation website built with **Flutter Web** and **Firebase**. Each guest gets a personal link, sees the wedding details, and can RSVP directly on the page. The RSVP is saved to Cloud Firestore.

The site has two layouts, which switch automatically at 600 px of screen width:

- **Desktop**: full-screen sections with a navigation bar.
- **Mobile**: a single scrolling page with a hamburger menu.

## Screenshots

### Desktop

**Hero** — countdown to the big day, with floating firefly lights.

![Desktop hero](docs/screenshots/desktop-hero.png)

**Our story** — a short note from the couple.

![Desktop story](docs/screenshots/desktop-story.png)

**Venue & rules** — venue information and the wedding rules.

![Desktop venue](docs/screenshots/desktop-venue.png)

**RSVP & wedding information** — a personalised greeting, attendance and alcohol-free options, and the event details.

![Desktop RSVP](docs/screenshots/desktop-rsvp.png)

**Gifts** — a message and a dialog with the banking details.

![Desktop gift](docs/screenshots/desktop-gift.png)

### Mobile

| Hero | Story | Venue | RSVP |
| --- | --- | --- | --- |
| ![Mobile hero](docs/screenshots/mobile-hero.png) | ![Mobile story](docs/screenshots/mobile-story.png) | ![Mobile venue](docs/screenshots/mobile-venue.png) | ![Mobile RSVP](docs/screenshots/mobile-rsvp.png) |

## Features

- **Live countdown** to the wedding day (months, weeks, days, hours, minutes, seconds)
- **Personalised guest links**: the guest's name is read from the end of the URL and shown in the RSVP greeting
- **RSVP form** saved to Cloud Firestore. Submitting again updates the guest's existing response.
- **Venue rules, event details and directions**, with a link to Google Maps
- **Accommodation page** with nearby guesthouses, ratings and distance from the venue
- **Gift section** with a banking details dialog
- **Hidden guest list** showing all responses
- **Animated floating fireflies** and hover glow buttons

## Tech stack

| Area | Tools |
| --- | --- |
| Framework | Flutter (Dart) |
| Backend | Firebase Core, Cloud Firestore |
| Hosting | Firebase Hosting |
| Typography | `google_fonts` (Playfair Display, Lora, Cinzel Decorative, Licorice) |
| Other | `url_launcher`, `web` |

## How guest links work

The part of the URL after the last `/` is used as the guest's name:

```
https://<your-site>/Chris        → "Hi Chris,"
https://<your-site>/Chris%20Jnr  → "Hi Chris Jnr,"
https://<your-site>/GuestList    → tapping the name opens the guest list
```

Each RSVP is stored in the `guests` Firestore collection:

| Field | Type | Meaning |
| --- | --- | --- |
| `name` | string | Guest name from the URL |
| `yes` | bool | Attending |
| `no` | bool | Not attending |
| `alcohol` | bool | Prefers alcohol-free |

## Project structure

```
lib/
  main.dart                 # Firebase init + app entry
  app.dart                  # MaterialApp + responsive desktop/mobile switch
  core/
    theme/                  # AppColors, AppTextStyles, AppSpacing, AppTheme
    constants/              # AppAssets (image paths), WeddingInfo (copy, dates, links)
    utils/                  # Screen helpers, countdown formatter
  features/
    home/
      desktop/              # Desktop page + sections (hero, story, venue, RSVP, gifts)
      mobile/               # Mobile page + sections
    accommodation/          # Accommodation pages
    guests/                 # Guest list view
  shared/widgets/           # Buttons, dialogs, fireflies, form controls
  models/                   # RSVP model
images/                     # Static image assets
docs/screenshots/           # Screenshots used in this README
```

## Reusable styling

All colors, fonts and spacing live in `lib/core/theme/`. Use these instead of hard-coded values:

```dart
import 'package:weddingsite2/core/theme/theme.dart';

Text(
  'Hello',
  style: AppTextStyles.heading(color: AppColors.gold),
);
```

| File | Purpose |
| --- | --- |
| `app_colors.dart` | Color tokens (gold, charcoal, cream, ...) |
| `app_text_styles.dart` | Display, heading, body, countdown, caption and button styles |
| `app_spacing.dart` | Spacing scale and the mobile breakpoint |
| `app_theme.dart` | Global `ThemeData` |

Wedding text, dates and links are kept in `lib/core/constants/wedding_info.dart`, and image paths in `app_assets.dart`.

## Getting started

**Prerequisites:** Flutter SDK (Dart 3.10 or newer) and a Firebase project with Cloud Firestore enabled.

```bash
flutter pub get
flutter run -d chrome
```

To test a personalised link locally, add a name to the URL (for example `http://localhost:<port>/Chris`).

### Build and deploy

```bash
flutter build web
firebase deploy --only hosting
```

Firebase Hosting serves `build/web` and rewrites every path to `index.html` (see `firebase.json`). This is what makes the personalised links work.

### Tests

```bash
flutter test
```

## Customising for your own wedding

1. Update the date, names, story text, venue rules and map link in `lib/core/constants/wedding_info.dart`.
2. Replace the images in `images/`.
3. Point `lib/main.dart` at your own Firebase project.
4. Adjust the palette and fonts in `lib/core/theme/`.

> **Note:** the countdown shows all zeros once the wedding date has passed.
> The date is currently set to 12 September 2025, so update `WeddingInfo.weddingDate` to see it count down.
