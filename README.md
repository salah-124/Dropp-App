# Dropp

A modern Flutter e-commerce application for browsing fashion products, managing a shopping bag and favourites, and completing checkout with delivery details.

## Features

- Onboarding flow
- Email authentication with sign-up, login, OTP verification, forgotten-password and reset-password screens
- Home, shop and product-search experiences
- Product details with ratings
- Favourites and shopping bag
- Address, delivery, checkout and order-review screens
- Profile, privacy and terms screens
- Light/dark theme option in the profile experience
- Loading skeletons and API error handling

## Tech Stack

Flutter · Dart · BLoC/Cubit · Dio · REST API · Shared Preferences · Flutter SVG · Skeletonizer

## Screenshots

<img src="docs/screenshots/dropp-01.jpg" alt="Dropp screenshot 1" width="240"> <img src="docs/screenshots/dropp-02.jpg" alt="Dropp screenshot 2" width="240"> <img src="docs/screenshots/dropp-03.jpg" alt="Dropp screenshot 3" width="240"> <img src="docs/screenshots/dropp-04.jpg" alt="Dropp screenshot 4" width="240"> <img src="docs/screenshots/dropp-05.jpg" alt="Dropp screenshot 5" width="240"> <img src="docs/screenshots/dropp-06.jpg" alt="Dropp screenshot 6" width="240"> <img src="docs/screenshots/dropp-07.jpg" alt="Dropp screenshot 7" width="240"> <img src="docs/screenshots/dropp-08.jpg" alt="Dropp screenshot 8" width="240"> <img src="docs/screenshots/dropp-09.jpg" alt="Dropp screenshot 9" width="240"> <img src="docs/screenshots/dropp-10.jpg" alt="Dropp screenshot 10" width="240"> <img src="docs/screenshots/dropp-11.jpg" alt="Dropp screenshot 11" width="240"> <img src="docs/screenshots/dropp-12.jpg" alt="Dropp screenshot 12" width="240"> <img src="docs/screenshots/dropp-13.jpg" alt="Dropp screenshot 13" width="240"> <img src="docs/screenshots/dropp-14.jpg" alt="Dropp screenshot 14" width="240"> <img src="docs/screenshots/dropp-15.jpg" alt="Dropp screenshot 15" width="240">


## Demo

[▶ Watch the demo video](docs/demo.mp4)

## Project Structure

The app is organised feature-first, with shared infrastructure separated from product features:

```text
lib/
├── core/
│   ├── constans/      # API endpoints, colours and app strings
│   ├── network/       # Dio client, API service, errors and exceptions
│   └── utils/         # SharedPreferences helper and form validators
├── features/
│   ├── onBoarding/    # views + widgets
│   ├── auth/          # AuthCubit + state, data (models + repository), views, widgets
│   ├── home/          # home view and widgets
│   ├── shop/          # data (model + repository), views and widgets
│   ├── search/        # search view
│   ├── item_detailes_view.dart/  # product-details view and widgets
│   ├── Favorites/     # favourites view and widgets
│   ├── bag/           # cart model, repository, view and widgets
│   └── checkout/      # address repository, address/checkout/review views, widgets
├── shared/            # reusable button, text, icon and search widgets
├── main.dart          # app entry point
└── root.dart          # root navigation shell
```

- **State management:** BLoC/Cubit (`AuthCubit`) for authentication flows.
- **Data layer:** feature repositories and models (auth, shop, bag, checkout) over the Dio client in `core/network`, with centralised API error handling.
- **Local storage:** Shared Preferences via the helper in `core/utils`.

## Getting Started

### Requirements

Flutter SDK and a connected device or emulator.

### Run

```bash
flutter pub get
flutter run
```

## Project Status

This project is part of Salah Ayman's application-development portfolio. Some features depend on external APIs or backend configuration.

## Author

**Salah Ayman**  
GitHub: https://github.com/salah-124
