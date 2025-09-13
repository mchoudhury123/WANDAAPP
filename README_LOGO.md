# Adding Your Logo to the Staff App

## Steps to Add Your Logo and Extract Colors

### 1. Add Your Logo File
1. Copy your `logo.png` file to the `assets/images/` folder in this project
2. The file should be named exactly `logo.png`
3. Supported formats: PNG, JPG, GIF

### 2. Restart the App
After adding your logo, restart the Flutter app:
```bash
flutter run -d chrome --web-port 3000
```

### 3. How It Works
- The app will automatically extract the dominant colors from your logo
- These colors will be used throughout the app for:
  - Primary color (main brand color)
  - Secondary color (accent color)
  - Gradients and UI elements
  - App bars and navigation

### 4. Color Extraction Process
The app analyzes your logo and:
- Samples pixels from the image
- Filters out very light/dark colors
- Identifies the most prominent colors
- Creates a color palette with variations
- Updates the entire app theme

### 5. Manual Color Override (Optional)
If you want to manually set colors instead of using logo extraction, you can modify the `AppColors` class in `lib/utils/app_colors.dart`:

```dart
static Color primary = const Color(0xFFYOUR_COLOR_HERE);
static Color secondary = const Color(0xFFYOUR_SECONDARY_COLOR);
static Color accent = const Color(0xFFYOUR_ACCENT_COLOR);
```

### 6. Current Status
- ✅ Color extraction system is ready
- ✅ App theme system is updated
- ✅ All UI components use the new color system
- ⏳ Waiting for your logo.png file

### 7. Troubleshooting
If the color extraction doesn't work:
- Make sure the logo file is named `logo.png`
- Ensure the file is in `assets/images/logo.png`
- Check the console for any error messages
- The app will fall back to default blue colors if extraction fails

### 8. Testing
Once you add your logo, you'll see:
- Updated app bar colors
- New gradient colors in welcome cards
- Updated navigation bar colors
- Consistent theming throughout all tabs

The app is ready to use your brand colors! Just add your logo.png file and restart the app.
