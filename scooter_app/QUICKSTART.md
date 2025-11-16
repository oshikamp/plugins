# Quick Start Guide - Smart E-Scooter App

## Get Running in 5 Minutes!

### Step 1: Install Flutter
If you haven't installed Flutter yet:
- Download from: https://flutter.dev/docs/get-started/install
- Follow the instructions for your OS (Windows/Mac/Linux)

### Step 2: Verify Installation
```bash
flutter doctor
```
Make sure there are no critical errors (warnings are okay for now).

### Step 3: Navigate to Project
```bash
cd scooter_app
```

### Step 4: Get Dependencies
```bash
flutter pub get
```

### Step 5: Run the App
```bash
flutter run
```

If you have multiple devices, choose one from the list.

## First Time Using the App

### 1. Register (30 seconds)
- Enter your name (e.g., "John Doe")
- Create password (minimum 6 characters)
- Add profile picture (optional - click the circle)
- Click "Register"

### 2. Make Your First Payment (1 minute)
- Click big green "New Payment" button
- Review the 100 LKR charge
- Click "Pay Now"
- Confirm payment
- Wait 2 seconds for processing

### 3. Connect to a Scooter (1 minute)
- After payment, you'll see available scooters
- Pick any scooter (they're all demo scooters)
- Click "Connect" button
- Wait 3 seconds for connection
- Get your digital license (automatic!)
- Click "Unlock & Start Ride"
- Enjoy your virtual ride! 🛴

### 4. Check Your History
- Go back to home screen
- See your payment in the history
- View your user profile with license badge

## Troubleshooting

**Can't install dependencies?**
```bash
flutter clean
flutter pub get
```

**App won't run?**
```bash
flutter doctor
# Fix any issues shown, then:
flutter run
```

**Need to restart fresh?**
```bash
flutter clean
flutter pub get
flutter run --uninstall-first
```

## Quick Commands Reference

| Command | Purpose |
|---------|---------|
| `flutter pub get` | Install dependencies |
| `flutter run` | Run the app |
| `flutter clean` | Clean build files |
| `flutter doctor` | Check setup |
| `flutter devices` | List available devices |
| `r` (in running app) | Hot reload |
| `R` (in running app) | Hot restart |
| `q` (in running app) | Quit |

## What's Included

✅ Beautiful animated UI with gradients
✅ User registration with profile pictures
✅ Secure login system
✅ Payment processing (100 LKR per ride)
✅ Payment history tracking
✅ Find nearby scooters
✅ Connect to scooters (simulated Bluetooth)
✅ Digital license issuance
✅ Unlock and ride features
✅ Smooth animations throughout

## Need More Help?

- Check `SETUP_GUIDE.md` for detailed instructions
- Check `README.md` for full documentation
- Review code comments in source files

---

**You're all set! Start riding! 🚀**
