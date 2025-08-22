# Truck Tracker App

A Flutter-based mobile application for tracking and managing truck fleets in real-time.

## Features

- **Real-time Truck Tracking**: Monitor truck locations and status updates
- **Fleet Management**: View all trucks with detailed information
- **Status Filtering**: Filter trucks by status (Active, Maintenance, Offline)
- **Driver Information**: Access driver details and contact information
- **Location Services**: GPS integration with permission handling
- **Responsive UI**: Modern Material Design 3 interface

## Screenshots

*Coming soon - Add screenshots of your app here*

## Getting Started

### Prerequisites

- Flutter SDK (3.9.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Android Emulator or physical device
- iOS Simulator or physical device (for iOS development)

### Installation

1. Clone the repository:
```bash
git clone <your-repo-url>
cd truck_tracker_app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── models/           # Data models
│   └── truck.dart   # Truck entity model
├── providers/        # State management
│   └── truck_provider.dart
├── screens/          # App screens
│   └── dashboard_screen.dart
├── services/         # Business logic services
│   └── location_service.dart
├── widgets/          # Reusable UI components
│   ├── truck_card.dart
│   └── status_filter.dart
├── utils/            # Utility functions
└── main.dart         # App entry point
```

## Dependencies

### Core Dependencies
- **provider**: State management
- **geolocator**: Location services
- **geocoding**: Address geocoding
- **google_maps_flutter**: Maps integration
- **http**: HTTP requests
- **shared_preferences**: Local storage
- **sqflite**: Local database
- **intl**: Internationalization
- **permission_handler**: Permission management

### UI Dependencies
- **flutter_svg**: SVG support
- **cached_network_image**: Image caching

## Architecture

The app follows a clean architecture pattern with:

- **Models**: Data entities and business objects
- **Providers**: State management using Provider pattern
- **Services**: Business logic and external integrations
- **Screens**: UI screens and navigation
- **Widgets**: Reusable UI components

## State Management

The app uses the Provider pattern for state management:
- `TruckProvider`: Manages truck data and location updates
- Reactive UI updates when data changes
- Centralized state for the entire application

## Location Services

- GPS permission handling
- Real-time location updates
- Address geocoding
- Distance calculations
- Location accuracy settings

## Future Enhancements

- [ ] Real-time map view with truck locations
- [ ] Push notifications for status changes
- [ ] Driver communication features
- [ ] Route optimization
- [ ] Fuel consumption tracking
- [ ] Maintenance scheduling
- [ ] Analytics dashboard
- [ ] Offline mode support
- [ ] Multi-language support
- [ ] Dark theme

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please open an issue in the GitHub repository.

---

**Built with Flutter & ❤️**
