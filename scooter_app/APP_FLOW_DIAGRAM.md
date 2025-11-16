# Smart E-Scooter App - Flow Diagrams

## 🔄 Complete Application Flow

```
┌─────────────────────────────────────────────────────────────────┐
│                         APP STARTS                               │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
                    ┌─────────────────┐
                    │  Splash Screen  │
                    │  (2 seconds)    │
                    │  - Animated logo│
                    │  - Loading      │
                    └────────┬────────┘
                             │
                    ┌────────▼────────┐
                    │ Check if logged │
                    │     in?         │
                    └────┬───────┬────┘
                         │       │
                    NO   │       │   YES
                         │       │
         ┌───────────────┘       └───────────────┐
         │                                       │
         ▼                                       ▼
┌─────────────────┐                    ┌─────────────────┐
│  Login Screen   │◄───────────────────┤  Home Screen    │
│                 │     Logout         │                 │
│  - Name input   │                    │  - User profile │
│  - Password     │                    │  - License      │
│  - Login btn    │                    │  - History      │
│  - Register link│                    │  - New Payment  │
└────┬───────┬────┘                    └────────┬────────┘
     │       │                                   │
     │       │                                   │
     │       └──────────┐                        │
     │                  │                        │
     │               Register                    │
     │                  │                   New Payment
     │                  ▼                        │
     │         ┌─────────────────┐              │
     │         │ Register Screen │              │
     │         │                 │              │
     │         │  - Name input   │              │
     │         │  - Password     │              │
     │         │  - Confirm pwd  │              │
     │         │  - Add picture  │              │
     │         │  - Register btn │              │
     │         └────────┬────────┘              │
     │                  │                        │
     └──────────────────┘                        │
          Registration                           │
           Complete                              │
              │                                  │
              └─────────────┐                    │
                            │                    │
                            ▼                    ▼
                    ┌─────────────────┐  ┌─────────────────┐
                    │  Home Screen    │  │ Payment Screen  │
                    │  (First time)   │  │                 │
                    │  - No history   │  │  - 100 LKR      │
                    │  - No license   │  │  - Ride details │
                    └────────┬────────┘  │  - User info    │
                             │           │  - Pay button   │
                             │           └────────┬────────┘
                             │                    │
                             │                    │ Confirm
                             │                    ▼
                             │           ┌─────────────────┐
                             │           │   Processing    │
                             │           │   (2 seconds)   │
                             │           └────────┬────────┘
                             │                    │
                             │                    ▼
                             │           ┌─────────────────┐
                             │           │ Success Dialog  │
                             │           │  - Checkmark    │
                             │           │  - Amount       │
                             │           │  - Message      │
                             │           └────────┬────────┘
                             │                    │
                             │              Find Scooter
                             │                    │
                             │                    ▼
                             │         ┌──────────────────────┐
                             └────────►│ Scooter Connection   │
                                       │ Screen               │
                                       │                      │
                                       │  - Search animation  │
                                       │  - List of scooters  │
                                       │  - Battery levels    │
                                       │  - Locations         │
                                       └──────────┬───────────┘
                                                  │
                                          Select & Connect
                                                  │
                                                  ▼
                                       ┌──────────────────────┐
                                       │   Connecting...      │
                                       │   (3 seconds)        │
                                       └──────────┬───────────┘
                                                  │
                                       ┌──────────▼───────────┐
                                       │   Connection         │
                                       │   Successful?        │
                                       └──────┬───────┬───────┘
                                              │       │
                                         YES  │       │  NO
                                              │       │
                              ┌───────────────┘       └────────────┐
                              │                                    │
                              ▼                                    ▼
                    ┌──────────────────┐                  ┌────────────────┐
                    │ Success Dialog   │                  │ Error Message  │
                    │  - Connected     │                  │  Try Again     │
                    │  - Battery info  │                  └────────────────┘
                    │  - License badge │                           │
                    │  - Unlock button │                           │
                    └────────┬─────────┘                           │
                             │                                     │
                        Unlock Scooter                             │
                             │                                     │
                             ▼                                     │
                    ┌──────────────────┐                           │
                    │   Unlocking...   │                           │
                    │   (1 second)     │                           │
                    └────────┬─────────┘                           │
                             │                                     │
                             ▼                                     │
                    ┌──────────────────┐                           │
                    │  Success! Enjoy  │                           │
                    │   Your Ride      │                           │
                    │  - Big checkmark │                           │
                    │  - Message       │                           │
                    └────────┬─────────┘                           │
                             │                                     │
                        Back to Home                               │
                             │                                     │
                             ▼                                     │
                    ┌──────────────────┐                           │
                    │  Home Screen     │◄──────────────────────────┘
                    │  - Updated       │
                    │  - License badge │
                    │  - Payment added │
                    └──────────────────┘
```

---

## 👤 User Authentication Flow

```
┌──────────────────┐
│   First Time     │
│      User        │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐      No Account
│  Login Screen    ├──────────────┐
└────────┬─────────┘              │
         │                        │
    Has Account                   │
         │                        ▼
         │              ┌──────────────────┐
         │              │ Register Screen  │
         │              │  1. Enter name   │
         │              │  2. Password     │
         │              │  3. Confirm pwd  │
         │              │  4. Add photo    │
         │              └────────┬─────────┘
         │                       │
         │                  Submit Form
         │                       │
         │                       ▼
         │              ┌──────────────────┐
         │              │  Validation      │
         │              │  - Name exists?  │
         │              │  - Pwd match?    │
         │              │  - Length OK?    │
         │              └────┬───────┬─────┘
         │                   │       │
         │              Valid│       │Invalid
         │                   │       │
         │                   ▼       ▼
         │         ┌──────────────┐ ┌────────────┐
         │         │ Save to      │ │Show Error  │
         │         │ SharedPrefs  │ └────────────┘
         │         └──────┬───────┘
         │                │
         │           Auto Login
         │                │
         └────────────────┘
                  │
                  ▼
         ┌──────────────────┐
         │   Home Screen    │
         │   (Logged In)    │
         └──────────────────┘
```

---

## 💳 Payment Processing Flow

```
┌──────────────────┐
│   Home Screen    │
└────────┬─────────┘
         │
    Click "New Payment"
         │
         ▼
┌──────────────────────┐
│  Payment Screen      │
│  Shows:              │
│  - Amount: 100 LKR   │
│  - Features          │
│  - User info         │
└────────┬─────────────┘
         │
    Click "Pay Now"
         │
         ▼
┌──────────────────────┐
│  Confirmation Dialog │
│  "Pay 100 LKR?"      │
└──┬────────────────┬──┘
   │                │
Cancel             Confirm
   │                │
   ▼                ▼
Back      ┌──────────────────┐
          │ Create Payment   │
          │ Record in        │
          │ SharedPreferences│
          └────────┬─────────┘
                   │
                   ▼
          ┌──────────────────┐
          │ Process Payment  │
          │ (Simulate 2 sec) │
          └────────┬─────────┘
                   │
          ┌────────▼────────┐
          │   Successful?   │
          └──┬───────────┬──┘
             │           │
        Success       Failure
             │           │
             ▼           ▼
    ┌──────────────┐ ┌────────────┐
    │ Update status│ │Show Error  │
    │ to 'success' │ └────────────┘
    └──────┬───────┘
           │
           ▼
    ┌──────────────────┐
    │ Success Dialog   │
    │ - Checkmark      │
    │ - Amount         │
    │ - "Find Scooter" │
    └────────┬─────────┘
             │
        User clicks
       "Find Scooter"
             │
             ▼
    ┌──────────────────┐
    │ Scooter Finder   │
    │ Screen           │
    └──────────────────┘
```

---

## 🛴 Scooter Connection Flow

```
┌──────────────────────┐
│ After Payment        │
│ or Manual Navigate   │
└──────────┬───────────┘
           │
           ▼
┌──────────────────────┐
│ Scooter Finder       │
│ - Search animation   │
└──────────┬───────────┘
           │
    API Call (Simulated)
           │
           ▼
┌──────────────────────┐
│ Show Available       │
│ Scooters (3)         │
│                      │
│ For each:            │
│ - Name               │
│ - Battery (colored)  │
│ - Location           │
│ - Connect button     │
└──────────┬───────────┘
           │
    User selects scooter
           │
           ▼
┌──────────────────────┐
│ Connecting...        │
│ (3 seconds)          │
│ - Show progress      │
└──────────┬───────────┘
           │
    ┌──────▼──────┐
    │ Connection  │
    │  Attempt    │
    └──┬───────┬──┘
       │       │
   Success   Failure
       │       │
       ▼       ▼
  ┌────────┐ ┌──────────┐
  │Success │ │Try Again │
  │Dialog  │ └──────────┘
  └───┬────┘
      │
      ▼
┌─────────────────────┐
│ Check if first      │
│ payment?            │
└──┬──────────────┬───┘
   │              │
 Yes             No
   │              │
   ▼              │
┌──────────────┐  │
│Issue License │  │
│Update User   │  │
│Show Badge    │  │
└──────┬───────┘  │
       │          │
       └──────┬───┘
              │
              ▼
     ┌──────────────────┐
     │ Show Connected   │
     │ Dialog           │
     │ - Battery        │
     │ - License badge  │
     │ - Unlock button  │
     └────────┬─────────┘
              │
         Click Unlock
              │
              ▼
     ┌──────────────────┐
     │ Unlocking...     │
     │ (1 second)       │
     └────────┬─────────┘
              │
              ▼
     ┌──────────────────┐
     │ Success!         │
     │ "Enjoy Ride"     │
     │ - Big checkmark  │
     └────────┬─────────┘
              │
         Back to Home
              │
              ▼
     ┌──────────────────┐
     │ Home Screen      │
     │ - Licensed       │
     │ - History updated│
     └──────────────────┘
```

---

## 🗄️ Data Flow Diagram

```
┌──────────────────────────────────────────────────────────┐
│                    User Actions                          │
└──────────────────────┬───────────────────────────────────┘
                       │
                       ▼
          ┌────────────────────────┐
          │      UI Screens        │
          │  (Login, Register,     │
          │   Home, Payment, etc)  │
          └────────┬───────────────┘
                   │
                   │ User Input
                   │ Button Clicks
                   ▼
          ┌────────────────────────┐
          │    Service Layer       │
          │                        │
          │  ┌──────────────────┐  │
          │  │  AuthService     │  │
          │  │  - register()    │  │
          │  │  - login()       │  │
          │  │  - logout()      │  │
          │  └──────────────────┘  │
          │                        │
          │  ┌──────────────────┐  │
          │  │  PaymentService  │  │
          │  │  - create()      │  │
          │  │  - process()     │  │
          │  │  - getHistory()  │  │
          │  └──────────────────┘  │
          │                        │
          │  ┌──────────────────┐  │
          │  │  ScooterService  │  │
          │  │  - find()        │  │
          │  │  - connect()     │  │
          │  │  - unlock()      │  │
          │  └──────────────────┘  │
          └────────┬───────────────┘
                   │
                   │ Data Operations
                   │
                   ▼
          ┌────────────────────────┐
          │    Data Models         │
          │                        │
          │  ┌──────────────────┐  │
          │  │   User Model     │  │
          │  │  - id, name      │  │
          │  │  - password      │  │
          │  │  - picture       │  │
          │  │  - hasLicense    │  │
          │  └──────────────────┘  │
          │                        │
          │  ┌──────────────────┐  │
          │  │ Payment Model    │  │
          │  │  - id, amount    │  │
          │  │  - status        │  │
          │  │  - scooterId     │  │
          │  └──────────────────┘  │
          │                        │
          │  ┌──────────────────┐  │
          │  │ Scooter Model    │  │
          │  │  - id, battery   │  │
          │  │  - location      │  │
          │  │  - available     │  │
          │  └──────────────────┘  │
          └────────┬───────────────┘
                   │
                   │ Serialize/Deserialize
                   │
                   ▼
          ┌────────────────────────┐
          │  SharedPreferences     │
          │  (Local Storage)       │
          │                        │
          │  Keys:                 │
          │  - users               │
          │  - currentUser         │
          │  - payments            │
          └────────────────────────┘
```

---

## 🎨 Screen Navigation Map

```
                    ┌──────────────┐
                    │   Splash     │
                    │   Screen     │
                    └───────┬──────┘
                            │
                ┌───────────┴───────────┐
                │                       │
                ▼                       ▼
        ┌──────────────┐        ┌──────────────┐
        │    Login     │◄──────►│   Register   │
        │   Screen     │        │   Screen     │
        └──────┬───────┘        └──────┬───────┘
               │                       │
               └───────────┬───────────┘
                           │
                           ▼
                   ┌──────────────┐
                   │     Home     │◄────┐
                   │    Screen    │     │
                   └──────┬───────┘     │
                          │             │
                          │             │
                          ▼             │
                   ┌──────────────┐     │
                   │   Payment    │     │
                   │   Screen     │     │
                   └──────┬───────┘     │
                          │             │
                          │             │
                          ▼             │
                   ┌──────────────┐     │
                   │   Scooter    │─────┘
                   │  Connection  │
                   │   Screen     │
                   └──────────────┘

Navigation Legend:
─────► Push (forward)
◄───── Push Replacement
◄────► Can go both ways
```

---

## 📱 State Management Flow

```
┌────────────────────────────────────────────────────┐
│               Widget (UI Screen)                   │
│                                                    │
│  ┌──────────────────────────────────────────┐    │
│  │           StatefulWidget                 │    │
│  │                                          │    │
│  │  State Variables:                        │    │
│  │  - _isLoading                           │    │
│  │  - _currentUser                         │    │
│  │  - _paymentHistory                      │    │
│  │  - _nearbyScooters                      │    │
│  └───────────┬──────────────────────────────┘    │
│              │                                    │
│              │ User Action                        │
│              │ (Button Click)                     │
│              ▼                                    │
│  ┌──────────────────────────────────────────┐    │
│  │         Event Handler Method             │    │
│  │         (e.g., _login())                 │    │
│  └───────────┬──────────────────────────────┘    │
│              │                                    │
└──────────────┼────────────────────────────────────┘
               │
               ▼
      ┌────────────────┐
      │ setState(() {  │
      │  _isLoading =  │
      │      true;     │
      │ });            │
      └────────┬───────┘
               │
               ▼ Widget Rebuilds
      ┌────────────────┐
      │  Show Loading  │
      │   Indicator    │
      └────────┬───────┘
               │
               ▼
      ┌────────────────┐
      │  Call Service  │
      │   (async)      │
      └────────┬───────┘
               │
               ▼
      ┌────────────────┐
      │  Get Response  │
      └────────┬───────┘
               │
               ▼
      ┌────────────────┐
      │ setState(() {  │
      │  _isLoading =  │
      │     false;     │
      │  _data = res;  │
      │ });            │
      └────────┬───────┘
               │
               ▼ Widget Rebuilds
      ┌────────────────┐
      │  Show Updated  │
      │    UI Data     │
      └────────────────┘
```

---

## 🔐 Authentication State

```
┌──────────────────────────────────────┐
│        App Launch                    │
└────────────┬─────────────────────────┘
             │
             ▼
    ┌────────────────────┐
    │ AuthService        │
    │ .isLoggedIn()      │
    └────────┬───────────┘
             │
             ▼
    ┌────────────────────┐
    │ Check SharedPrefs  │
    │ for 'currentUser'  │
    └────┬───────────┬───┘
         │           │
    Exists        Null
         │           │
         ▼           ▼
    ┌────────┐  ┌────────┐
    │  Home  │  │ Login  │
    │ Screen │  │ Screen │
    └────────┘  └────────┘

Session States:
- Logged Out: currentUser = null
- Logged In:  currentUser = User object
```

---

**Use these diagrams to understand the complete app flow! 📊**
