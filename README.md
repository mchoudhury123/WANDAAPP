# Staff Portal - Flutter App

A production-ready Flutter staff application that connects to the existing Firebase project `nail-salon-crm`. This app provides staff members with essential features for managing their work schedules, clocking in/out, viewing payroll, and accessing their profile.

## 🚀 Features

### Core Features
- **Authentication**: Email/password login with staff role validation
- **Dashboard**: Welcome screen with clock status, next shift, and salary summary
- **Rota**: View upcoming shifts for the next 14 days
- **Time Clock**: Geofenced clock in/out with location validation
- **Salary**: View payroll records and payslip access
- **Profile**: Staff information and settings

### Technical Features
- **Firebase Integration**: Connected to existing `nail-salon-crm` project
- **Offline Support**: Firestore offline persistence with cache indicators
- **Geofencing**: Location-based clock in/out validation
- **Clean Architecture**: Repository pattern with Riverpod state management
- **Type Safety**: Freezed models with JSON serialization
- **Error Handling**: Comprehensive error handling with user-friendly messages
- **Security**: Firestore security rules for data protection

## 🏗️ Architecture

```
lib/
├── core/           # Environment, constants, logging, utils
├── data/           # Models, repositories, Firestore sources
├── domain/         # Entities, value objects
├── features/       # Feature-specific screens and logic
│   ├── auth/
│   ├── home/
│   ├── rota/
│   ├── timeclock/
│   ├── payroll/
│   └── profile/
├── routes/         # Navigation configuration
├── ui/             # Theme, widgets
├── app.dart        # Main app configuration
└── main.dart       # Entry point
```

## 📦 Dependencies

### Core Firebase
- `firebase_core`: Firebase initialization
- `firebase_auth`: Authentication
- `cloud_firestore`: Database
- `firebase_analytics`: Analytics
- `firebase_crashlytics`: Crash reporting

### State Management & Navigation
- `flutter_riverpod`: State management
- `go_router`: Navigation

### Data Models
- `freezed`: Immutable data classes
- `json_serializable`: JSON serialization

### Location & Storage
- `geolocator`: Location services
- `flutter_secure_storage`: Secure storage

### Utilities
- `intl`: Internationalization
- `equatable`: Value equality

## 🛠️ Setup Instructions

### 1. Firebase Configuration

The app is already configured to use the `nail-salon-crm` Firebase project. The configuration is generated in `lib/firebase_options.dart`.

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Generate Code

```bash
flutter packages pub run build_runner build
```

### 4. Deploy Firestore Rules

```bash
firebase deploy --only firestore:rules
```

### 5. Seed Sample Data

1. Create a user in Firebase Auth with email/password
2. Update the `staffId` in `scripts/seed_data.dart` with the actual UID
3. Run the seed script:

```bash
dart run scripts/seed_data.dart
```

### 6. Run the App

```bash
flutter run -d chrome
```

## 📊 Firestore Collections

### staff/{staffId}
- `role`: "staff" | "admin"
- `active`: boolean
- `defaultWorksiteId`: string
- `displayName`: string
- `email`: string
- `phone`: string

### shifts/{shiftId}
- `staffId`: string
- `locationId`: string
- `start`: timestamp
- `end`: timestamp
- `status`: "scheduled" | "confirmed" | "completed" | "cancelled"
- `notes`: string

### timeClock/{recordId}
- `staffId`: string
- `shiftId`: string (optional)
- `type`: "in" | "out"
- `timestamp`: timestamp
- `worksiteId`: string
- `geo`: {lat, lng, accuracy}
- `method`: "mobile" | "web" | "manual"
- `notes`: string

### worksites/{worksiteId}
- `name`: string
- `geo`: {lat, lng, accuracy}
- `radiusMeters`: number
- `address`: string
- `description`: string
- `active`: boolean

### payroll/{payId}
- `staffId`: string
- `periodStart`: timestamp
- `periodEnd`: timestamp
- `gross`: number
- `net`: number
- `commission`: number
- `tips`: number
- `deductions`: number
- `currency`: "QAR"
- `payslipUrl`: string (optional)
- `status`: "pending" | "approved" | "paid"

## 🔒 Security Rules

The Firestore security rules ensure that:

- Staff can only read their own data
- Staff can create time clock records for themselves
- Staff cannot modify or delete records after creation
- All other access is denied by default

## 🌍 Localization

- **Timezone**: Asia/Qatar
- **Currency**: QAR (Qatari Riyal)
- **Language**: English (configurable)

## 📱 Platform Support

This app is designed to be platform-agnostic and supports:
- Web (Chrome, Safari, Firefox)
- Mobile (iOS/Android) - requires platform-specific configuration
- Desktop (Windows, macOS, Linux)

## 🧪 Testing

### Firebase Emulator Tests

The app includes Firebase Emulator tests to verify security constraints:

```bash
firebase emulators:start
flutter test
```

### Manual Testing Checklist

1. **Authentication**
   - [ ] Sign in with valid staff credentials
   - [ ] Block access for non-staff roles
   - [ ] Block access for inactive staff

2. **Time Clock**
   - [ ] Clock in within worksite geofence
   - [ ] Block clock in outside geofence
   - [ ] Clock out successfully
   - [ ] Prevent clock out when not clocked in

3. **Data Access**
   - [ ] View only own shifts
   - [ ] View only own payroll records
   - [ ] Cannot modify any data

## 🚀 Deployment

### Web Deployment

```bash
flutter build web
firebase deploy --only hosting
```

### Mobile Deployment

For iOS/Android deployment, you'll need to:
1. Add platform-specific configuration
2. Configure bundle IDs and signing
3. Add platform-specific Firebase configuration

## 🔧 Configuration

### Environment Variables

The app uses the following configuration:
- Firebase project: `nail-salon-crm`
- Default timezone: `Asia/Qatar`
- Default currency: `QAR`
- Geofence radius: 100 meters (configurable)
- Clock window: ±2 hours from shift start

### Feature Toggles

- Offline persistence: Enabled
- Crashlytics: Enabled
- Analytics: Enabled
- Location services: Required for time clock

## 📞 Support

For issues or questions:
1. Check the Firebase console for errors
2. Review Firestore security rules
3. Verify staff user permissions
4. Check location permissions

## 📄 License

This project is part of the Nail Salon CRM system and is proprietary software.

---

**Note**: This app is designed to work with the existing `nail-salon-crm` Firebase project. Make sure you have the necessary permissions to access the project and its data.