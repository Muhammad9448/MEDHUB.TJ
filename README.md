# CareConnect - Doctor Appointment Booking App

A pixel-perfect Flutter mobile application for booking doctor appointments, built with modern architecture and best practices.

## Features

- **Splash Screen**: Beautiful animated splash screen with CareConnect branding
- **Onboarding**: Multi-page onboarding experience with smooth animations
- **Home Screen**: Complete home interface with:
  - Location selection
  - Search functionality
  - Upcoming appointments
  - Doctor specialties
  - Nearby hospitals
  - Promotional content
- **Multi-language Support**: English, Russian, and Tajik localization
- **Modern UI/UX**: Clean, professional design with consistent theming

## Architecture

### State Management
- **Riverpod**: Modern state management solution for Flutter
- **Providers**: Well-organized provider structure for different app states

### Navigation
- **GoRouter**: Declarative routing solution for Flutter
- **Clean Routes**: Organized route structure with named routes

### API Layer
- **Dio**: HTTP client for API calls
- **Mock API Service**: Simulated API responses for development
- **Data Models**: Clean, typed data models for all entities

### UI Components
- **Reusable Widgets**: Custom button, text field, cards, and more
- **Consistent Theming**: AppColors, AppTextStyles, and AppSizes constants
- **Responsive Design**: Adapts to different screen sizes

## Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_sizes.dart
│   │   └── app_text_styles.dart
│   ├── localization/
│   │   ├── app_localizations.dart
│   │   ├── localization_en.dart
│   │   ├── localization_ru.dart
│   │   └── localization_tg.dart
│   └── router/
│       └── app_router.dart
├── data/
│   ├── models/
│   │   ├── doctor.dart
│   │   ├── appointment.dart
│   │   └── specialty.dart
│   └── services/
│       └── mock_api_service.dart
├── presentation/
│   ├── screens/
│   │   ├── splash_screen.dart
│   │   ├── onboarding_screen.dart
│   │   └── home_screen.dart
│   └── widgets/
│       ├── custom_button.dart
│       ├── custom_text_field.dart
│       ├── doctor_card.dart
│       └── specialty_card.dart
├── providers/
│   └── providers.dart
└── main.dart
```

## Getting Started

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code
- Android/iOS emulator or device

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd login_medhub
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Dependencies

### Core Dependencies
- `flutter_riverpod`: State management
- `go_router`: Navigation
- `dio`: HTTP client
- `intl`: Internationalization
- `shared_preferences`: Local storage

### Development Dependencies
- `flutter_lints`: Code quality and style

## Localization

The app supports three languages:
- **English (en)**: Default language
- **Russian (ru)**: Russian localization
- **Tajik (tg)**: Tajik localization

Localization files are located in `lib/core/localization/` and can be easily extended for additional languages.

## Customization

### Colors
Edit `lib/core/constants/app_colors.dart` to customize the app's color scheme.

### Text Styles
Modify `lib/core/constants/app_text_styles.dart` to adjust typography.

### Sizes
Update `lib/core/constants/app_sizes.dart` to change spacing and dimensions.

## Mock API

The app includes a comprehensive mock API service that simulates:
- Doctor listings
- Appointment management
- Specialty information
- Search functionality

This allows for full development and testing without backend dependencies.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please open an issue in the repository or contact the development team.

---

**Built with ❤️ using Flutter**
