# Smart E-Scooter App

A Flutter mobile application for managing smart electric scooter rentals - University Project.

## Features

### Authentication
- **User Registration**: Users can register with name, password, and optional profile picture
- **User Login**: Secure login with name and password
- **Profile Management**: View and manage user profile information

### Payment System
- **One-Ride Payment**: Pay 100 LKR (Sri Lankan Rupees) for a single ride
- **Payment History**: View complete payment transaction history
- **Secure Processing**: Simulated secure payment processing

### Scooter Management
- **Find Nearby Scooters**: Search for available electric scooters nearby
- **Scooter Details**: View battery level, location, and availability
- **Connect to Scooter**: Bluetooth-based connection simulation
- **Unlock Scooter**: Unlock and start your ride after successful payment
- **License Issuance**: Automatic digital license issued after first successful payment

### User Interface
- **Beautiful Animations**: Smooth transitions and engaging animations
- **Gradient Designs**: Modern gradient backgrounds
- **Responsive Design**: Adaptive UI for different screen sizes
- **Loading States**: Clear loading indicators for all operations
- **Error Handling**: Comprehensive error messages and validation

## Technical Stack

- **Framework**: Flutter (Dart)
- **State Management**: Provider pattern with setState
- **Local Storage**: SharedPreferences for data persistence
- **Image Handling**: Image Picker for profile pictures
- **Animations**: Flutter's built-in animation framework
- **UI Components**: Material Design 3

## Project Structure

```
scooter_app/
├── lib/
│   ├── main.dart                  # App entry point with splash screen
│   ├── models/                    # Data models
│   │   ├── user_model.dart
│   │   ├── payment_model.dart
│   │   └── scooter_model.dart
│   ├── services/                  # Business logic services
│   │   ├── auth_service.dart
│   │   ├── payment_service.dart
│   │   └── scooter_service.dart
│   ├── screens/                   # UI screens
│   │   ├── register_screen.dart
│   │   ├── login_screen.dart
│   │   ├── home_screen.dart
│   │   ├── payment_screen.dart
│   │   └── scooter_connection_screen.dart
│   ├── widgets/                   # Reusable widgets
│   └── utils/                     # Utilities and constants
│       └── constants.dart
└── pubspec.yaml                   # Project dependencies
```

## Installation

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / Xcode (for emulator)
- VS Code / Android Studio (IDE)

### Steps

1. **Clone or extract the project**
   ```bash
   cd scooter_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## Usage Flow

1. **Registration/Login**
   - Open the app to see the splash screen
   - Register a new account with name and password
   - Optionally add a profile picture
   - Or login with existing credentials

2. **Home Screen**
   - View your profile information
   - Check payment history
   - Tap "New Payment" to start a ride

3. **Payment**
   - Review the ride cost (100 LKR)
   - Confirm payment
   - Wait for payment processing
   - Receive confirmation

4. **Connect to Scooter**
   - App automatically searches for nearby scooters
   - View available scooters with battery levels
   - Select and connect to a scooter
   - Receive digital license (first time)
   - Unlock scooter and start riding

## Key Features Implemented

### Security
- Password validation (minimum 6 characters)
- User authentication persistence
- Secure data storage using SharedPreferences

### User Experience
- Smooth page transitions
- Loading indicators
- Success/error messages
- Pull-to-refresh functionality
- Responsive forms with validation

### Animations
- Splash screen animation
- Login/Register fade transitions
- Payment success animation
- Scooter search radar animation
- Connection success animations
- Pulse effects on important buttons

### Data Management
- User profile with optional image
- Payment transaction history
- Scooter availability tracking
- License status management

## Future Enhancements

- Real Bluetooth connectivity for scooters
- GPS tracking for real-time scooter location
- Payment gateway integration (PayPal, Stripe)
- Ride history with routes
- Rating and review system
- Push notifications
- QR code scanning for scooters
- Multiple payment methods
- Referral system
- In-app chat support

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.6
  google_fonts: ^6.1.0
  provider: ^6.1.1
  shared_preferences: ^2.2.2
  image_picker: ^1.0.7
  flutter_animate: ^4.5.0
  lottie: ^3.0.0
  http: ^1.2.0
  uuid: ^4.3.3
  path_provider: ^2.1.2
  flutter_blue_plus: ^1.31.11
  geolocator: ^11.0.0
  intl: ^0.19.0
```

## Testing

### Manual Testing Scenarios

1. **User Registration**
   - Test with valid credentials
   - Test with existing username
   - Test password validation

2. **User Login**
   - Test with valid credentials
   - Test with invalid credentials
   - Test remember me functionality

3. **Payment Flow**
   - Complete a payment
   - Cancel a payment
   - View payment history

4. **Scooter Connection**
   - Search for scooters
   - Connect to available scooter
   - Handle connection failures
   - Unlock scooter

## Platform Support

- ✅ Android
- ✅ iOS
- ⚠️ Web (limited - camera and Bluetooth features may not work)

## Permissions Required

### Android (android/app/src/main/AndroidManifest.xml)
```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.CAMERA"/>
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.BLUETOOTH"/>
<uses-permission android:name="android.permission.BLUETOOTH_ADMIN"/>
<uses-permission android:name="android.permission.BLUETOOTH_CONNECT"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
```

### iOS (ios/Runner/Info.plist)
```xml
<key>NSCameraUsageDescription</key>
<string>We need camera access to take profile pictures</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>We need photo library access to select profile pictures</string>
<key>NSBluetoothAlwaysUsageDescription</key>
<string>We need Bluetooth to connect to scooters</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>We need location access to find nearby scooters</string>
```

## Screenshots

The app includes:
- Animated splash screen with logo
- Beautiful gradient login/register screens
- Home screen with user profile and payment history
- Payment screen with ride details
- Scooter finder with search animation
- Connection success with license issuance

## Credits

**University Project**
- Smart Electric Scooter Management System
- Developed using Flutter & Dart
- Local data storage for demo purposes

## License

This is a university project for educational purposes.

## Support

For issues or questions:
1. Check the code comments
2. Review Flutter documentation
3. Check dependencies documentation

---

**Note**: This is a prototype/demo application. For production use, implement:
- Real backend API
- Actual payment gateway
- Real Bluetooth connectivity
- Enhanced security measures
- Server-side validation
- Database integration
