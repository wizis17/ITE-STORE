# ITE Store (Flutter)

Demo store app with API-backed products, search, category filtering, cart, and order success flow.

## Features
- Load products from API (Demo environment by default)
- Search products by name/description
- Category chips filter by keywords
- Add to cart from product grid
- Cart totals and checkout
- Order success page with real totals

## Requirements
- Flutter SDK (stable)

## Run (Android / iOS)
```bash
flutter pub get
flutter run
```

## Run (Web - Chrome)
The API images are on a different domain, so web needs a local CORS proxy.

Terminal 1:
```bash
dart run tool/proxy_server.dart
```

Terminal 2:
```bash
flutter run -d chrome
```

## API Environment
The default environment is **Demo**. You can change it in:
```
lib/services/product_api.dart
```
Update the default base URL used by `fetchProducts()` and `productsUri()`.

## Notes
- Cart starts empty; add items from the Home page using the **+** button.
