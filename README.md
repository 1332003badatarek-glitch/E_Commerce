# E-Shop (Flutter E-Commerce App)

A production-ready, cross-platform e-commerce mobile application built with **Flutter** and **Clean Architecture**. Designed with scalability, maintainability, and strict separation of concerns in mind.

> **Status:** Active Development — Core architecture, Authentication, and Products Data/Domain layers are complete. Presentation layer and additional shopping features are in progress.

---

## Architecture

This project strictly follows **Clean Architecture** principles across features to keep business logic independent from frameworks, UI, and external data sources:

* **Domain Layer:** Entities, repository contracts (abstract classes), and use cases. Zero dependencies on Flutter or external packages (pure Dart except `dartz` for `Either`).
* **Data Layer:** Remote data sources (`Retrofit`), models with `toEntity()` / `toQueryMap()` extension methods (avoiding unnecessary boilerplate mapper folders), and repository implementations with centralized error handling.
* **Presentation Layer:** State management using `flutter_bloc` (**Cubit**), reactive UI screens, and clean widgets.

### Folder Structure

```text
lib/
├── core/
│   ├── cache/             # Local & secure storage abstractions
│   ├── entities/          # Shared entities (e.g., PaginatedData)
│   ├── errors/            # Centralized ErrorHandler, Failures, and ServerException
│   ├── networking/        # Dio setup, interceptors, JWT handling
│   └── di/                # Dependency injection (get_it ServiceLocator)
└── features/
    ├── auth/              # Authentication feature (Completed)
    ├── user/              # User profile & session management
    └── products/          # Products catalog, filters & details (In Progress)
        ├── data/
        │   ├── data_source/remote_data/
        │   ├── models/
        │   └── repos/
        ├── domain/
        │   ├── entities/
        │   ├── repo/
        │   └── use_cases/
        └── presentation/
```

---

## Tech Stack & Tools

| Category | Technology |
| :--- | :--- |
| **Framework & Language** | Flutter, Dart |
| **Architecture** | Clean Architecture |
| **State Management** | `flutter_bloc` (Cubit) |
| **Dependency Injection** | `get_it` |
| **Networking** | `Dio`, `Retrofit` (REST API + JWT Authentication) |
| **Functional Error Handling** | `dartz` (`Either<Failure, T>`) |
| **Code Generation** | `build_runner`, `json_serializable`, `retrofit_generator` |
| **Local Storage** | Secure Storage (Tokens) & Local Storage (Caching) |
| **Design** | Figma |

---

## Key Engineering Highlights

* **Centralized Error Handling:** Every repository call wraps API requests in `try/catch` blocks, validates critical null responses using custom `ServerException`s, and maps errors to typed `Failure` objects via `ErrorHandler.handle()`.
* **Clean Data Mapping:** Uses Dart `extension` methods inside models and repository implementations (`toEntity()`, `toQueryMap()`) instead of bloated external mapper directories—eliminating coupling between the `ApiService` and the `Domain` layer.
* **Scalable Filtering & Pagination:** `ProductsApiService` uses `@Queries() Map<String, dynamic>` paired with a generic `PaginatedData<T>` entity to easily support search, categories, brands, price ranges, and sorting.
* **Intentional Git History:** Structured commits following Conventional Commits (`feat`, `refactor`, `docs`) to document architectural decisions and progression.

---

## Features & Roadmap

### Completed
* [x] **Core Infrastructure:** Networking (`Dio`/`Retrofit`), centralized `ErrorHandler`, local/secure storage abstractions, and `get_it` setup.
* [x] **Authentication:** Sign In, Sign Up, Sign Out, JWT token persistence, and session checking (`isLoggedIn`).
* [x] **User Feature:** `UserModel` with extension mapping and cached user serialization.
* [x] **Products (Domain & Data):** Product entities, `ProductFilterParams`, Retrofit API service, response models, `ProductsRepo` contract, and `ProductsRepoImpl`.

### In Progress
* [ ] **Products (Presentation):** `ProductsCubit`, state management for pagination/filters, product listing UI, and product details screen.
* [ ] **Dependency Injection:** Registering Products dependencies in `ServiceLocator`.

### Planned
* [ ] **Categories & Brands:** Browsing and filtering products by category and brand.
* [ ] **Search & Advanced Filtering:** Live keyword search, price range filtering, and sorting.
* [ ] **Shopping Cart:** Add/remove items, update quantities, and cart persistence.
* [ ] **Wishlist / Favorites:** Saving favorite products synced with the backend.
* [ ] **Checkout & Orders:** Shipping address management, payment integration, and order history.
* [ ] **Automated Testing:** Unit tests (Repos, UseCases, Cubits), widget tests, and integration tests.

---

## Getting Started

1. **Clone the repository:**
   ```bash
   git clone <https://github.com/1332003badatarek-glitch/E_Commerce.git>
   cd e_commerce
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run code generation:**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app:**
   ```bash
   flutter run
   ```

---

## Screenshots & Demo
*Coming soon — will be added once the core UI flows are finalized.*