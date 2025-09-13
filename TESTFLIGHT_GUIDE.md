# TestFlight Upload Guide for Wanda Staff App

## Prerequisites
- [ ] Apple Developer Account ($99/year)
- [ ] Xcode installed on your Mac
- [ ] Flutter development environment set up
- [ ] iOS device for testing (optional but recommended)

## Step 1: Configure Bundle Identifier and Signing

### In Xcode (ios/Runner.xcworkspace):
1. **Open the project**: `open ios/Runner.xcworkspace`
2. **Select Runner project** in the navigator
3. **Select Runner target**
4. **Go to "Signing & Capabilities" tab**
5. **Change Bundle Identifier** from `com.example.staffAppDemo` to something unique like:
   - `com.yourcompany.wandastaff`
   - `com.yourname.wandastaff`
   - `com.wanda.staffapp` (already set in project file)
6. **Check "Automatically manage signing"**
7. **Select your Apple Developer Team**

## Step 2: Build the App

### Option A: Using the Script
```bash
./scripts/build_for_testflight.sh
```

### Option B: Manual Build
```bash
flutter clean
flutter pub get
flutter build ios --release
```

## Step 3: Archive and Upload

### In Xcode:
1. **Select "Any iOS Device (arm64)"** as the destination
2. **Product > Archive** (or Cmd+Shift+B)
3. **Wait for archive to complete**
4. **Window > Organizer** (or Cmd+Shift+O)
5. **Select your archive**
6. **Click "Distribute App"**
7. **Choose "App Store Connect"**
8. **Choose "Upload"**
9. **Follow the upload wizard**

## Step 4: Configure in App Store Connect

### After successful upload:
1. **Go to [App Store Connect](https://appstoreconnect.apple.com)**
2. **Select your app** (or create new app if first time)
3. **Fill in app information**:
   - App Name: "Wanda Staff"
   - Subtitle: "Staff Management App"
   - Category: Business
   - Age Rating: 4+ (or appropriate for your content)
4. **Add app description**:
   ```
   Wanda Staff is a comprehensive staff management application designed to streamline workplace operations. Features include:
   
   • Time clock and attendance tracking
   • Schedule management
   • Payroll integration
   • Staff profile management
   • Real-time notifications
   
   Perfect for businesses looking to modernize their staff management processes.
   ```

## Step 5: TestFlight Configuration

### In App Store Connect:
1. **Go to TestFlight tab**
2. **Add internal testers** (your team members)
3. **Add external testers** (up to 10,000 for external testing)
4. **Configure test information**:
   - What to Test: "Core functionality, time clock features, schedule management"
   - Test Notes: "Please test all major features and report any issues"
5. **Submit for Beta Review** (required for external testing)

## Step 6: Testing

### For Testers:
1. **Install TestFlight app** from App Store
2. **Accept invitation** via email
3. **Download and test** the app
4. **Provide feedback** through TestFlight

## Troubleshooting

### Common Issues:

#### "No profiles found" error:
- Make sure you're signed in to Xcode with your Apple ID
- Check that your Apple Developer account is active
- Verify the bundle identifier is unique

#### Build fails:
- Run `flutter doctor` to check for issues
- Make sure all dependencies are installed
- Check that iOS deployment target is compatible

#### Upload fails:
- Verify your Apple Developer account has the right permissions
- Check that the app version number is higher than previous uploads
- Ensure all required app information is filled in App Store Connect

## App Information Summary

- **App Name**: Wanda Staff
- **Bundle ID**: com.wanda.staffapp (change to your own)
- **Version**: 1.0.0 (Build 2)
- **Minimum iOS**: 12.0
- **Features**: Time clock, scheduling, payroll, staff management
- **Firebase**: Integrated for backend services

## Next Steps After TestFlight

1. **Gather feedback** from testers
2. **Fix any critical issues**
3. **Prepare for App Store submission**:
   - App Store screenshots
   - App Store description
   - Privacy policy
   - App Store review guidelines compliance

## Support

If you encounter issues:
1. Check Apple Developer documentation
2. Review Flutter iOS deployment guide
3. Check Xcode console for detailed error messages
4. Ensure all certificates and provisioning profiles are valid

---

**Good luck with your TestFlight launch! 🚀**
