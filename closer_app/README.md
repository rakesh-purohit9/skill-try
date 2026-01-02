# Closer - Long Distance Date Planner

A Flutter mobile app for long-distance couples to stay connected through synchronized calendars, virtual date ideas, and shared dreams.

## Features

- **Countdown Timer**: Track time until your next in-person meetup
- **Shared Calendar**: Schedule dates across timezones with dual-time display
- **Date Ideas**: Browse and save virtual date suggestions
- **Bucket List**: Build and track shared dreams and goals
- **Partner Connection**: Easy partner linking with invite codes

## Design System

Built with a comprehensive design system featuring:

- **Color Palette**: Dusk Purple primary, Sunset Coral secondary, Golden Hour accents
- **Typography**: Fraunces for display, Inter for body, JetBrains Mono for time
- **Spacing**: Consistent 4px grid system
- **Animations**: Smooth, intentional motion with spring physics

## Project Structure

```
lib/
├── core/
│   ├── theme/          # Design tokens (colors, typography, spacing)
│   ├── router/         # Navigation with GoRouter
│   └── shell/          # Main app shell with bottom nav
├── features/
│   ├── onboarding/     # Welcome and partner connection
│   ├── home/           # Dashboard with countdown
│   ├── calendar/       # Shared calendar
│   ├── ideas/          # Date ideas browser
│   ├── bucket_list/    # Shared dreams
│   └── profile/        # Settings and preferences
└── widgets/
    ├── buttons/        # Primary, secondary, icon buttons
    ├── cards/          # Base card, idea cards, event cards
    ├── inputs/         # Text fields, toggles
    ├── navigation/     # Bottom nav, headers, tabs
    └── feedback/       # Countdown, empty states, toasts
```

## Getting Started

1. Install dependencies:
   ```bash
   flutter pub get
   ```

2. Run the app:
   ```bash
   flutter run
   ```

## Dependencies

- `flutter_riverpod` - State management
- `go_router` - Navigation
- `phosphor_flutter` - Duotone icons
- `google_fonts` - Typography
- `shimmer` - Loading states

## Demo Mode

Enter "demo" or any 4+ character code in the partner connection screen to explore the app without a real partner connection.
