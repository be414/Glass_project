# Vision Glasses 👓

A Flutter eyewear shopping app, built from the Figma prototype
"Vision Glasses" (Sign Up → Login → Onboarding → Home → Shop → Settings).

## Getting started

```bash
flutter pub get
flutter run
```

Requires Flutter 3.19+ / Dart 3.3+. No backend or API keys are needed —
everything runs on local mock data and in-memory state.

## Screens

| Screen | File |
|---|---|
| Onboarding (3-page swipeable) | `lib/screens/onboarding/onboarding_screen.dart` |
| Login | `lib/screens/auth/login_screen.dart` |
| Sign Up | `lib/screens/auth/signup_screen.dart` |
| Home | `lib/screens/home/home_screen.dart` |
| Shop (search + filter + grid) | `lib/screens/shop/shop_screen.dart` |
| Product Detail | `lib/screens/product/product_detail_screen.dart` |
| Wishlist | `lib/screens/wishlist/wishlist_screen.dart` |
| Cart / Checkout | `lib/screens/cart/cart_screen.dart` |
| Settings / Profile | `lib/screens/profile/profile_screen.dart` |

## Features implemented

- **Onboarding carousel** — swipeable `PageView` with dot indicators, Skip
  and Next/Get Started actions.
- **Auth flow (mock)** — Sign Up and Login forms with real client-side
  validation (email format, password length, matching passwords, terms
  checkbox), loading state, and error messages. Wire `AuthProvider` up to
  a real backend by replacing the two methods `login()` / `signUp()`.
- **Home** — personalized greeting, search bar, promo banner, category
  shortcuts, featured products grid, Virtual Try-On & Eye Exam banners.
- **Shop** — live search + category filter chips over the shared product
  catalog.
- **Product detail** — rating, description, add-to-cart with snackbar
  confirmation.
- **Wishlist** — tap the heart on any product card anywhere in the app to
  save/remove it; badge counter on the tab bar.
- **Cart** — quantity steppers, subtotal/shipping/total breakdown, mock
  checkout that clears the cart.
- **Settings** — edit profile (bottom sheet), language picker, **working
  Dark Mode toggle** that swaps the whole app's `ThemeData` live, logout
  with confirmation dialog.
- **State management** — `provider` package, four `ChangeNotifier`s:
  `AuthProvider`, `CartProvider`, `WishlistProvider`, `ThemeProvider`.

## Assets

There is no photo library for this build — every frame/lens graphic is
drawn procedurally via `GlassesPainter` (`lib/widgets/glasses_painter.dart`),
a `CustomPainter` that renders a stylised pair of glasses in any frame
color. This keeps the app dependency-free (no image downloads) while
still giving every product a distinct look. Swap `GlassesArt` for a real
`Image.network`/`Image.asset` once you have product photography.

The app icon (`assets/icon.png`) is a simple generated glasses mark on the
brand blue (`#0077CE`).

## Project structure

```
lib/
  theme/            # colors, spacing, ThemeData (light + dark)
  models/           # Product, AppUser
  data/             # static catalog + category lists
  providers/        # AuthProvider, CartProvider, WishlistProvider, ThemeProvider
  widgets/          # buttons, input field, product card, painter, misc UI
  screens/
    onboarding/
    auth/
    home/
    shop/
    product/
    wishlist/
    cart/
    profile/
    main/           # bottom navigation host
  main.dart
```

## Next steps you may want

- Persist `hasSeenOnboarding` / auth session with `shared_preferences` so
  users aren't dropped back to onboarding on every cold start.
- Replace mock auth with Firebase Auth / your API.
- Replace `GlassesArt` with real product photos.
- Add a real Virtual Try-On (ARCore/ARKit) integration behind the
  "Launch Now" button.
