# SafeAura 🛡️
### Modern Women Safety App — Flutter Production Build

A startup-quality women safety application built with Flutter, featuring real-time SOS alerts, live location sharing, emergency contact management, and a polished Material 3 UI.

---

## 🚀 Quick Start

### 1. Prerequisites
```bash
flutter --version   # Requires Flutter 3.16+ / Dart 3.0+
```

### 2. Install Dependencies
```bash
cd safeaura
flutter pub get
```

### 3. Download Fonts (Required)
Download these fonts and place in `assets/fonts/`:

**Poppins** (from Google Fonts):
- `Poppins-Regular.ttf`
- `Poppins-Medium.ttf`
- `Poppins-SemiBold.ttf`
- `Poppins-Bold.ttf`

**Inter** (from Google Fonts):
- `Inter-Regular.ttf`
- `Inter-Medium.ttf`
- `Inter-SemiBold.ttf`

Quick download via terminal:
```bash
# Using google_fonts package instead (easier) — see note below
```

> **Font Note:** If you'd rather skip manual font download, remove the `fonts:` section from `pubspec.yaml` and replace `fontFamily: 'Poppins'` / `fontFamily: 'Inter'` in `app_theme.dart` with `GoogleFonts.poppins()` / `GoogleFonts.inter()` style calls. The `google_fonts` package is already in `pubspec.yaml`.

### 4. Run the App
```bash
flutter run
```

---

## 📁 Project Structure

```
safeaura/
├── lib/
│   ├── main.dart                    # App entry point + providers
│   ├── theme/
│   │   └── app_theme.dart           # Colors, typography, shadows, radius tokens
│   ├── models/
│   │   ├── user_model.dart          # User data model
│   │   ├── contact_model.dart       # Emergency contact model
│   │   └── alert_model.dart         # Alert history model
│   ├── services/
│   │   └── app_provider.dart        # All ChangeNotifier providers:
│   │                                #   AuthProvider, ContactsProvider,
│   │                                #   SosProvider, AlertsProvider,
│   │                                #   SettingsProvider
│   ├── routes/
│   │   └── app_router.dart          # GoRouter with auth guard + transitions
│   ├── widgets/
│   │   └── app_widgets.dart         # Reusable UI components:
│   │                                #   GradientButton, GlassCard, AppTextField,
│   │                                #   AppAvatar, StatusBadge, QuickActionTile,
│   │                                #   ShieldLogo, SectionHeader, InfoRow, etc.
│   └── screens/
│       ├── splash/
│       │   └── splash_screen.dart   # Animated shield logo + auto-navigate
│       ├── onboarding/
│       │   └── onboarding_screen.dart  # 3-page PageView onboarding
│       ├── auth/
│       │   ├── login_screen.dart    # Phone + password login, Google UI
│       │   └── register_screen.dart # Full registration with validation
│       ├── home/
│       │   ├── main_shell.dart      # Floating bottom nav shell (GoRouter ShellRoute)
│       │   ├── home_screen.dart     # Dashboard: greeting, status, SOS, quick actions
│       │   └── contacts_screen.dart # Emergency contacts CRUD + validation
│       ├── sos/
│       │   └── sos_screen.dart      # Countdown, active SOS, fake call, alarm
│       ├── map/
│       │   └── map_screen.dart      # Live map placeholder, safe walk, tracking
│       ├── alerts/
│       │   └── alerts_screen.dart   # Alert history with tabs + styled cards
│       └── profile/
│           ├── profile_screen.dart  # Editable profile, stats, menu
│           └── settings_screen.dart # Toggle safety features, SOS config
├── assets/
│   ├── fonts/                       # Poppins + Inter font files
│   ├── images/                      # App images
│   ├── icons/                       # Custom icons
│   └── animations/                  # Lottie JSON files
└── pubspec.yaml
```

---

## 🎨 Design System

| Token | Value |
|-------|-------|
| Primary | `#7F5AF0` |
| Secondary | `#FF6FA5` |
| Gradient | `#7F5AF0 → #FF6FA5` |
| Background | `#F8F7FF` |
| Surface | `#FFFFFF` |
| Emergency | `#FF3B5C` |
| Success | `#10B981` |
| Text Primary | `#1F1F2E` |
| Text Secondary | `#6E6E8D` |

---

## 📱 Screens & Features

| Screen | Features |
|--------|----------|
| Splash | Animated shield fade-in, auto-navigate by auth state |
| Onboarding | 3-page PageView, dot indicators, skip/next |
| Login | Phone + password, Google Sign-In UI, validation |
| Register | Full form with email/phone/password validation |
| Home | Greeting, safety card, pulsing SOS, quick actions, contacts preview, mini map |
| SOS | Idle → Countdown animation → Active alert with contacts notified |
| Live Map | Custom map painter, safe walk, live tracking toggle |
| Alerts | Tab-filtered history (All/Active/Resolved) with rich cards |
| Profile | Editable info, stats, menu, logout |
| Contacts | Add/edit/delete contacts, color picker, relationship dropdown |
| Settings | Toggle switches for shake SOS, location, fake call, biometrics, etc. |

---

## 🔌 Adding Real Features

### Google Maps
1. Add your API key to `android/app/src/main/AndroidManifest.xml`:
   ```xml
   <meta-data android:name="com.google.android.geo.API_KEY" android:value="YOUR_KEY"/>
   ```
2. Replace `_MapView` in `map_screen.dart` with `GoogleMap(...)` widget

### Firebase Auth
1. Run `flutterfire configure` 
2. Replace dummy login in `AuthProvider.login()` with:
   ```dart
   await FirebaseAuth.instance.signInWithPhoneNumber(phone);
   ```

### SMS Alerts (Real SOS)
Replace the dummy SOS trigger in `SosProvider._triggerSOS()` with:
```dart
// Using Twilio / Firebase Cloud Functions
await SmsService.sendAlert(contacts, location);
```

---

## 🧪 Test Credentials (Demo)
- **Phone:** `+91 98765 43210`
- **Password:** `password123`

---

## 📦 Key Dependencies

| Package | Purpose |
|---------|---------|
| `provider ^6.1.1` | State management |
| `go_router ^13.2.0` | Navigation with auth guard |
| `google_fonts ^6.2.1` | Typography |
| `flutter_animate ^4.5.0` | Animations |
| `google_maps_flutter ^2.6.0` | Maps (needs API key) |
| `geolocator ^11.0.0` | Location services |
| `shared_preferences ^2.2.2` | Local storage |
| `flutter_local_notifications` | Push notifications |
| `permission_handler ^11.3.0` | Runtime permissions |

---

## ⚙️ Platform Config

### Android (`android/app/src/main/AndroidManifest.xml`)
```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
<uses-permission android:name="android.permission.SEND_SMS"/>
<uses-permission android:name="android.permission.CALL_PHONE"/>
<uses-permission android:name="android.permission.VIBRATE"/>
<uses-permission android:name="android.permission.USE_BIOMETRIC"/>
```

### iOS (`ios/Runner/Info.plist`)
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>SafeAura needs your location for SOS alerts</string>
<key>NSLocationAlwaysUsageDescription</key>
<string>SafeAura tracks your location for Safe Walk mode</string>
```

### Minimum SDK (android/app/build.gradle)
```gradle
minSdkVersion 21
targetSdkVersion 34
```

---

## 🛠️ Common Issues

**Font not found error:**  
→ Ensure font files are physically in `assets/fonts/` AND listed in `pubspec.yaml`

**GoRouter redirect loop:**  
→ Check that `AuthProvider` is initialized before the router is created (it is — uses `Builder` in `main.dart`)

**Maps not showing:**  
→ The map screen uses a custom `CustomPainter` placeholder. Add your Google Maps API key and swap to `GoogleMap` widget.

**Build fails on `google_maps_flutter`:**  
→ Set `minSdkVersion 21` in `android/app/build.gradle`

---

*SafeAura — Your safety, always near* 🛡️💜
