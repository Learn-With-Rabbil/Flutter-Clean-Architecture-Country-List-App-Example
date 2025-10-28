![1.jpg](1.jpg)
![2.jpg](2.jpg)
![3.jpg](3.jpg)


# Country List App

A Flutter application that displays a list of countries with search functionality, built using a simplified clean architecture and BLoC state management.

## Features

- Display list of all countries
- Search countries by name
- Modern and clean UI
- Simplified Architecture
- BLoC State Management
- HTTP network requests
- Pull-to-refresh functionality
- Error handling with retry functionality

## Architecture

This app follows a **simplified clean architecture** with clear separation of concerns:

### 1. Core Layer
- **API**: REST API service (api_service.dart)
- **Models**: Data models with JSON serialization (country_model.dart)
- **Repository**: Connects API to BLoC (country_repository.dart)
- **Constants**: API endpoints configuration

### 2. Features Layer
- **BLoC**: State management (Events, States, BLoC)
- **Pages**: UI screens
- **Widgets**: Reusable UI components

### 3. App Layer
- **main.dart**: App entry point
- **app.dart**: MaterialApp setup with theme

## Project Structure

```
lib/
├── main.dart                       # App entry point
├── app.dart                        # MaterialApp setup
│
├── core/
│   ├── api/
│   │   └── api_service.dart        # REST API calls
│   ├── models/
│   │   └── country_model.dart      # Country data model
│   ├── repository/
│   │   └── country_repository.dart # Repository layer
│   └── constants/
│       └── api_endpoints.dart      # API endpoints
│
└── features/
    └── country_list/
        ├── bloc/
        │   ├── country_bloc.dart   # Business logic
        │   ├── country_event.dart  # Events
        │   └── country_state.dart  # States
        ├── pages/
        │   └── country_list_page.dart  # Main UI page
        └── widgets/
            └── country_tile.dart       # Country item widget
```

## API Endpoints

**Base URL**: `https://countrylist.teamrabbil.com`

1. **Get Country List**
   - Endpoint: `/api/country-list`
   - Method: GET
   - Returns: Array of all countries

2. **Search Country by Name**
   - Endpoint: `/api/country-search?name={query}`
   - Method: GET
   - Returns: Array of matching countries

## Getting Started

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK
- iOS Simulator / Android Emulator / Physical Device

### Installation

1. Clone the repository
```bash
git clone <repository-url>
cd country_list_app
```

2. Install dependencies
```bash
flutter pub get
```

3. Run the app
```bash
flutter run
```

### Build for Release

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

## Usage
1. **View Countries**: Launch the app to see all countries
2. **Search**: Use the search bar to filter countries by name
3. **Clear Search**: Tap the clear button (X) to reset the search
4. **Refresh**: Pull down to refresh the country list

## State Management

The app uses **BLoC (Business Logic Component)** pattern:

- `CountryBloc`: Manages country list state
- `CountryEvent`: User actions (LoadCountries, SearchCountries, ClearSearch)
- `CountryState`: UI states (Initial, Loading, Loaded, Error)

## Error Handling

- Exception handling for network errors
- User-friendly error messages
- Retry functionality on errors
- Loading states with progress indicators

## Code Quality

- ✅ Static analysis with `flutter analyze`
- ✅ Clean code principles
- ✅ Separation of concerns
- ✅ Simple and maintainable architecture

## Testing

Run tests:
```bash
flutter test
```
