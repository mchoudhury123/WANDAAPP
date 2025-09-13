#!/bin/bash

# Build and upload to TestFlight script for Wanda Staff App
# Make sure you have Xcode and Xcode Command Line Tools installed

echo "🚀 Building Wanda Staff App for TestFlight..."

# Clean previous builds
echo "🧹 Cleaning previous builds..."
flutter clean
flutter pub get

# Build for iOS release
echo "📱 Building iOS app..."
flutter build ios --release

# Check if build was successful
if [ $? -eq 0 ]; then
    echo "✅ iOS build successful!"
    echo ""
    echo "📋 Next steps:"
    echo "1. Open Xcode: open ios/Runner.xcworkspace"
    echo "2. Select your development team in Signing & Capabilities"
    echo "3. Change Bundle Identifier to something unique (e.g., com.yourcompany.wandastaff)"
    echo "4. Archive the app: Product > Archive"
    echo "5. Upload to App Store Connect: Window > Organizer > Distribute App"
    echo ""
    echo "🎉 Your app is ready for TestFlight upload!"
else
    echo "❌ Build failed. Please check the errors above."
    exit 1
fi
