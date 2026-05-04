# flux_simple

[![Flutter](https://img.shields.io/badge/Flutter-3.41+-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.11+-0175C2?logo=dart)](https://dart.dev)
[![CI](https://github.com/Fayziddin2000/flux_simple/actions/workflows/ci.yml/badge.svg)](https://github.com/Fayziddin2000/flux_simple/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

> The minimum viable Clean Architecture Flutter app: 3 layers, 1 feature, no codegen, no DI container. Read this first if [flux_starter](https://github.com/Fayziddin2000/flux_starter) feels overwhelming.

<p align="center">
  <img src="docs/screenshots/products.png" width="240" alt="Products list" />
</p>

## Why this exists

`flux_starter` is the template you fork for a real project. `flux_simple` is the **stripped-down version that fits on one page** so you can see the layer boundaries without getting lost in tooling.

What you get:
- Three layers (`domain`, `data`, `presentation`) with explicit boundaries
- One feature: list products from [dummyjson.com](https://dummyjson.com)
- BLoC for state, plain `http` for networking, manual `fromJson` parsing
- One test showing how to mock the API client

What you don't get (intentionally):
- ❌ DI containers (GetIt, Provider) — `main.dart` wires layers by hand
- ❌ Code generation (Retrofit, json_serializable) — `fromJson` is a constructor
- ❌ Routing — single screen
- ❌ Theme switching, i18n, offline cache — that's `flux_advanced`

## Architecture

```mermaid
flowchart TD
  UI[ProductsScreen] -- event --> BLoC[ProductsBloc]
  BLoC -- call --> UC[GetProducts use case]
  UC --> RI[ProductsRepository interface]
  RI -.implements.-> Impl[ProductsRepositoryImpl]
  Impl --> API[ApiClient http wrapper]
  API --> Net[(dummyjson.com)]
  Net --> API --> Impl
  Impl -- DataState&lt;List&lt;Product&gt;&gt; --> UC --> BLoC
  BLoC -- state --> UI
```

## File layout (~13 files in `lib/`)

```
lib/
├── core/
│   ├── api_client.dart        # http wrapper
│   └── data_state.dart        # DataSuccess<T> / DataFailure<T>
├── domain/                    # pure Dart
│   ├── entities/product.dart
│   ├── repositories/products_repository.dart   # interface
│   └── usecases/get_products.dart
├── data/                      # impl details
│   ├── models/product_model.dart                # DTO with fromJson
│   └── repositories/products_repository_impl.dart
└── presentation/
    ├── bloc/products_bloc.dart                  # event + state + bloc in one file
    └── screens/products_screen.dart
```

`main.dart` wires it together by hand:

```dart
final apiClient = ApiClient();
final repository = ProductsRepositoryImpl(apiClient);
final getProducts = GetProducts(repository);

runApp(FluxSimpleApp(getProducts: getProducts));
```

That's all the DI you need at this scale. As the project grows, swap in GetIt — see [flux_starter](https://github.com/Fayziddin2000/flux_starter).

## Quick start

```bash
git clone https://github.com/Fayziddin2000/flux_simple.git
cd flux_simple
flutter pub get
flutter run
```

No `build_runner`, no `intl_utils:generate`. Just `flutter run`.

## Testing

```bash
flutter test
```

The single test mocks `ApiClient` and verifies the repository maps both success and failure paths.

## Next steps

When you outgrow this:
1. **`flux_starter`** — adds GetIt + Retrofit + auto_route + i18n + theme cubits
2. **`flux_advanced`** — adds auth flow, offline cache, cart, multi-language

## License

MIT — see [LICENSE](LICENSE).
