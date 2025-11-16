# Smart E-Scooter App - Setup & Development Guide

## Quick Start

### Prerequisites Checklist
- [ ] Flutter SDK installed (3.0.0+)
- [ ] Dart SDK installed
- [ ] Android Studio OR Xcode installed
- [ ] An emulator/simulator OR physical device
- [ ] Git (optional)

### Installation Steps

#### 1. Navigate to Project Directory
```bash
cd scooter_app
```

#### 2. Install Dependencies
```bash
flutter pub get
```

#### 3. Check Flutter Setup
```bash
flutter doctor
```
Fix any issues shown by flutter doctor before proceeding.

#### 4. Run the App

**For Android:**
```bash
flutter run
# Or specify device
flutter run -d <device-id>
```

**For iOS (Mac only):**
```bash
cd ios
pod install
cd ..
flutter run -d <device-id>
```

**List available devices:**
```bash
flutter devices
```

## Development Workflow

### Project Structure Overview

```
scooter_app/
├── lib/
│   ├── main.dart                          # App entry point
│   ├── models/                            # Data models
│   │   ├── user_model.dart                # User data structure
│   │   ├── payment_model.dart             # Payment transaction structure
│   │   └── scooter_model.dart             # Scooter data structure
│   ├── services/                          # Business logic
│   │   ├── auth_service.dart              # Authentication logic
│   │   ├── payment_service.dart           # Payment processing
│   │   └── scooter_service.dart           # Scooter management
│   ├── screens/                           # UI Screens
│   │   ├── register_screen.dart           # User registration
│   │   ├── login_screen.dart              # User login
│   │   ├── home_screen.dart               # Main dashboard
│   │   ├── payment_screen.dart            # Payment processing
│   │   └── scooter_connection_screen.dart # Scooter finder
│   └── utils/
│       └── constants.dart                 # App constants
├── assets/
│   ├── images/                            # Image assets
│   └── animations/                        # Animation files
├── android/                               # Android specific files
├── ios/                                   # iOS specific files
└── pubspec.yaml                           # Dependencies
```

## Key Features Implementation

### 1. Authentication System
- **Location**: `lib/services/auth_service.dart`
- **Storage**: SharedPreferences (local storage)
- **Features**:
  - User registration with validation
  - Secure login
  - Session persistence
  - Profile picture support

### 2. Payment System
- **Location**: `lib/services/payment_service.dart`
- **Features**:
  - One-ride payment (100 LKR)
  - Payment history tracking
  - Transaction status management
  - Simulated payment processing

### 3. Scooter Management
- **Location**: `lib/services/scooter_service.dart`
- **Features**:
  - Find nearby scooters (simulated)
  - Battery level display
  - Connection simulation
  - Unlock mechanism
  - License issuance

## Testing the App

### Test User Flow

1. **First Time User:**
   - Open app → Splash screen
   - Register with name, password
   - Add profile picture (optional)
   - Redirected to Home screen

2. **Make a Payment:**
   - Click "New Payment" button
   - Review amount (100 LKR)
   - Confirm payment
   - Wait for processing (2 seconds)
   - See success message

3. **Connect to Scooter:**
   - After payment, automatically go to scooter finder
   - View 3 available scooters
   - Select a scooter
   - Click "Connect"
   - Wait for connection (3 seconds)
   - License issued automatically (first time)
   - Unlock scooter
   - Start ride

4. **Returning User:**
   - Open app → Splash screen
   - Auto-login if previously logged in
   - View payment history on home screen

### Test Scenarios

#### Registration Tests
```
✓ Valid registration (name + password + image)
✓ Valid registration (name + password, no image)
✗ Duplicate username (should fail)
✗ Password < 6 characters (should fail)
✗ Empty name field (should fail)
```

#### Login Tests
```
✓ Valid credentials
✗ Invalid password (should fail)
✗ Non-existent user (should fail)
✗ Empty fields (should fail)
```

#### Payment Tests
```
✓ Complete payment flow
✓ Cancel payment
✓ View payment history
✓ Multiple payments
```

#### Scooter Tests
```
✓ Find nearby scooters
✓ Connect to available scooter
✓ Connection retry on failure
✓ Unlock scooter
✓ License issuance (first payment)
```

## Common Issues & Solutions

### Issue 1: Dependencies Not Installing
```bash
# Solution:
flutter clean
flutter pub get
```

### Issue 2: Build Fails on Android
```bash
# Solution:
cd android
./gradlew clean
cd ..
flutter clean
flutter build apk
```

### Issue 3: iOS Build Fails
```bash
# Solution:
cd ios
pod deintegrate
pod install
cd ..
flutter clean
flutter run
```

### Issue 4: Image Picker Not Working
**Android**: Check AndroidManifest.xml has camera permissions
**iOS**: Check Info.plist has camera/photo permissions

### Issue 5: App Crashes on Startup
```bash
# Clear app data and reinstall:
flutter clean
flutter run --uninstall-first
```

## Customization Guide

### Change Ride Price
**File**: `lib/screens/payment_screen.dart`
```dart
final double _rideAmount = 100.0; // Change this value
```

### Change App Colors
**File**: `lib/main.dart`
```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: Colors.blue, // Change to your color
)
```

### Change App Name
**File**: `pubspec.yaml`
```yaml
name: scooter_app # Change this
```

**File**: `android/app/src/main/AndroidManifest.xml`
```xml
android:label="Smart E-Scooter" <!-- Change this -->
```

### Add More Scooters
**File**: `lib/services/scooter_service.dart`
```dart
Future<List<Scooter>> findNearbyScooters() async {
  // Add more Scooter objects to the list
}
```

## Building for Release

### Android APK
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (for Google Play)
```bash
flutter build appbundle --release
```

### iOS (Mac only)
```bash
flutter build ios --release
```

## Performance Tips

1. **Image Optimization**
   - Profile pictures are compressed to 512x512
   - Quality set to 75%
   - Stored locally

2. **Animation Performance**
   - Use `AnimationController` properly
   - Dispose controllers in `dispose()`
   - Use `const` constructors where possible

3. **State Management**
   - Minimal rebuilds with `setState`
   - Efficient list rendering with `ListView.builder`
   - Lazy loading for images

## Database Structure (SharedPreferences)

### Keys Used:
- `users`: List of all registered users
- `currentUser`: Currently logged-in user
- `payments`: All payment transactions

### Data Format:
```json
// User
{
  "id": "uuid",
  "name": "John Doe",
  "password": "password123",
  "profilePicturePath": "/path/to/image.jpg",
  "registeredDate": "2024-01-15T10:30:00.000",
  "hasLicense": true
}

// Payment
{
  "id": "uuid",
  "userId": "user-uuid",
  "amount": 100.0,
  "currency": "LKR",
  "paymentDate": "2024-01-15T10:30:00.000",
  "status": "successful",
  "scooterId": "scooter_001",
  "rideId": "ride-uuid"
}
```

## Adding New Features

### Example: Add Rating System

1. **Create Model** (`lib/models/rating_model.dart`)
```dart
class Rating {
  final String id;
  final String userId;
  final String scooterId;
  final double rating;
  final String comment;
  final DateTime createdAt;
}
```

2. **Create Service** (`lib/services/rating_service.dart`)
```dart
class RatingService {
  Future<void> addRating(Rating rating) async {
    // Implementation
  }
}
```

3. **Create UI** (`lib/screens/rating_screen.dart`)
```dart
class RatingScreen extends StatefulWidget {
  // Implementation
}
```

4. **Integrate in Flow**
- Add navigation after ride completion
- Display ratings on scooter cards

## Debugging

### Enable Debug Logging
```dart
// Add to main.dart
void main() {
  debugPrint('App started');
  runApp(const ScooterApp());
}
```

### View Logs
```bash
flutter logs
```

### Debug Mode Hot Reload
- Press `r` in terminal to hot reload
- Press `R` to hot restart
- Press `q` to quit

## Contributing

For university project collaboration:

1. Create a new branch for features
2. Test thoroughly before merging
3. Document all changes
4. Update this guide if needed

## Production Checklist

Before deploying to production:

- [ ] Replace simulated services with real APIs
- [ ] Implement actual Bluetooth connectivity
- [ ] Integrate real payment gateway
- [ ] Add backend server
- [ ] Implement proper authentication (JWT, OAuth)
- [ ] Add analytics and crash reporting
- [ ] Implement proper error handling
- [ ] Add user feedback system
- [ ] Security audit
- [ ] Performance testing
- [ ] Update privacy policy
- [ ] App store assets ready

## Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [Material Design](https://material.io/design)
- [Flutter Packages](https://pub.dev/)

## Support

For questions or issues:
1. Check Flutter documentation
2. Review code comments
3. Check Stack Overflow
4. Review package documentation

---

**Happy Coding! 🚀**
