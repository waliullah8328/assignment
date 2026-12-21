# Good Goods — Flutter shop assignment

A small shopping app built with Flutter 3.47.7 and Dart 3.13.5. It uses DummyJSON for product data, Bloc/Cubit for state, and `shared_preferences` to retain the shopping bag after an app restart.

## Run it

```sh
flutter pub get
flutter run
```

The app uses the public DummyJSON API and needs an internet connection to load products. No API key or extra configuration is required.

## Included

- Two-column product grid, 10-product pagination, pull to refresh, and a 400 ms debounced search.
- API-backed category chips and product details with a swipeable image gallery, rating, stock, discount, and original price.
- Persistent shopping bag with quantity controls, item removal, discounted line totals, and a cart count badge.
- Checkout summary with a fixed $5 delivery fee, order confirmation, and cart clearing.
- Loading, empty, API/network error, and retry states.
- Persisted light/dark theme toggle and a shared floating toast style.

## Architecture

The app is grouped by feature. Each data layer handles API or local storage details, domain contains entities/repository contracts/use cases, and presentation contains screens and Cubits.

```text
lib/
├── app.dart
├── core/theme/
├── features/
│   ├── cart/
│   │   ├── data/repositories/
│   │   ├── domain/entities/
│   │   └── presentation/{cubit,screens}/
│   ├── products/
│   │   ├── data/{datasources,models,repositories}/
│   │   ├── domain/{entities,repositories,usecases}/
│   │   └── presentation/{cubit,screens}/
│   └── shop/presentation/{screens,widgets}/
└── main.dart
```

## State management

Cubit is used for product browsing and cart state. Product events such as search, category selection, refresh, and pagination map directly to explicit Cubit methods; the cart Cubit owns quantity and total calculations while the repository persists updates.

## Remaining assignment items

- Add 3–5 device screenshots or a short recording after running the app on a device/emulator.
- Public GitHub submission and email delivery are external submission steps.
