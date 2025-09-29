# TestFlight Preparation Checklist

## ✅ Completed Preparations

### 1. Bundle Identifier Fixed
- **Issue**: Mismatch between Xcode project (`com.mchoudhury.wandastaff`) and Firebase config (`com.example.staffAppDemo`)
- **Fix**: Updated `ios/Runner/GoogleService-Info.plist` to use correct bundle ID
- **Status**: ✅ COMPLETED

### 2. App Version Updated
- **Current Version**: 1.0.0+3
- **Status**: ✅ COMPLETED

### 3. iOS Configuration Verified
- **Deployment Target**: iOS 13.0
- **Bundle ID**: com.mchoudhury.wandastaff
- **Display Name**: Wanda Staff
- **Status**: ✅ COMPLETED

### 4. Firebase Configuration
- **Project ID**: nail-salon-crm
- **GoogleService-Info.plist**: Updated with correct bundle ID
- **Firestore Rules**: Deployed and active
- **Status**: ✅ COMPLETED

### 5. iOS Permissions
- **Location**: When In Use & Always
- **Camera**: For profile photos
- **Photo Library**: For profile photos
- **Status**: ✅ COMPLETED

### 6. Dependencies Updated
- **CocoaPods**: Updated and installed
- **Flutter**: Clean build performed
- **Status**: ✅ COMPLETED

## 🔧 Next Steps for Xcode

### 1. Open Project in Xcode
```bash
cd /Users/mohammedchoudhury/staff_app_demo
open ios/Runner.xcworkspace
```

### 2. Verify Project Settings
- **Bundle Identifier**: `com.mchoudhury.wandastaff`
- **Version**: 1.0.0
- **Build**: 3
- **Deployment Target**: iOS 13.0

### 3. Code Signing Setup
- **Team**: Select your Apple Developer Team
- **Provisioning Profile**: Automatic or Manual
- **Signing Certificate**: iOS Distribution

### 4. Build Configuration
- **Scheme**: Runner
- **Configuration**: Release
- **Destination**: Any iOS Device (arm64)

### 5. Archive for TestFlight
1. Select **Product → Archive**
2. Wait for build to complete
3. In Organizer, click **Distribute App**
4. Select **App Store Connect**
5. Select **Upload**
6. Follow the upload process

## 🚨 Critical Requirements

### Apple Developer Account
- [ ] Active Apple Developer Program membership ($99/year)
- [ ] App Store Connect access
- [ ] Valid signing certificates

### App Store Connect Setup
- [ ] Create new app in App Store Connect
- [ ] Use bundle ID: `com.mchoudhury.wandastaff`
- [ ] Set app name: "Wanda Staff"
- [ ] Configure app information and metadata

### TestFlight Requirements
- [ ] Upload successful build
- [ ] Add test users
- [ ] Configure testing groups
- [ ] Submit for review (if needed)

## ✅ Current Status: Ready for Xcode Project Format Change

**Issue**: Template compilation error in gRPC-Core with Xcode 16
**Solution**: BoringSSL-GRPC `-G` flag issue fixed, now need project format change
**Status**: Ready for Xcode project format change

### ✅ Fixed Issues:
- **BoringSSL-GRPC `-G` flag**: ✅ RESOLVED
- **Bundle ID mismatch**: ✅ RESOLVED  
- **Firebase configuration**: ✅ RESOLVED
- **App version**: ✅ UPDATED (1.0.0+3)

### 🎯 Final Step: Change Project Format in Xcode

**In Xcode (Project is now open):**
1. **Select "Runner" project** in the left navigator
2. **Go to File → Project Settings**
3. **Change "Build System"** to "Legacy Build System"
4. **Or change "Project Format"** to "Xcode 13.0-compatible"
5. **Clean Build Folder**: Product → Clean Build Folder
6. **Try Archive**: Product → Archive

This will resolve the remaining gRPC-Core template compilation issue!

### Recommended Xcode Versions:
- **Xcode 13.4.1** (Most compatible)
- **Xcode 14.3** (Good compatibility)
- **Xcode 15.0** (Should work)

### Build Instructions:

#### Option 1: Change Xcode Project Format (Recommended)
1. **Open Project**: `open ios/Runner.xcworkspace`
2. **Change Project Format**: 
   - Select "Runner" project in navigator
   - Go to "File" → "Project Settings"
   - Change "Build System" to "Legacy Build System"
   - Or change "Project Format" to "Xcode 13.0-compatible"
3. **Clean Build**: Product → Clean Build Folder
4. **Archive**: Product → Archive
5. **Upload**: Distribute App → App Store Connect

#### Option 2: Use Older Xcode Version
1. **Install Xcode 13/14** (if not already installed)
2. **Open Project**: `open ios/Runner.xcworkspace`
3. **Clean Build**: Product → Clean Build Folder
4. **Archive**: Product → Archive
5. **Upload**: Distribute App → App Store Connect

### Why This Works:
- Older Xcode versions have more lenient C++ template compilation
- gRPC-Core is fully compatible with Xcode 13/14
- No template syntax issues
- Cleaner build process

## 🔍 Pre-Upload Checklist

### Code Signing
- [ ] Valid iOS Distribution certificate
- [ ] Valid provisioning profile
- [ ] Team ID matches certificate

### Build Settings
- [ ] Release configuration
- [ ] Optimized build
- [ ] No debug symbols in release
- [ ] Bitcode disabled (required for Flutter)

### App Store Connect
- [ ] App created with correct bundle ID
- [ ] App information completed
- [ ] Screenshots uploaded (if required)
- [ ] App description written

## 🐛 Common Issues & Solutions

### Issue: "No matching provisioning profiles found"
**Solution**: 
1. Check Apple Developer account
2. Regenerate provisioning profiles
3. Update team in Xcode

### Issue: "Bundle identifier conflicts"
**Solution**: 
1. Verify bundle ID in Xcode matches App Store Connect
2. Check Firebase configuration

### Issue: "Firebase initialization fails"
**Solution**: 
1. Verify GoogleService-Info.plist is included
2. Check bundle ID matches Firebase project
3. Ensure Firebase project has iOS app configured

### Issue: "Build fails with CocoaPods"
**Solution**: 
1. Run `cd ios && pod install --repo-update`
2. Clean build folder
3. Rebuild project

## 📱 Testing Before Upload

### Local Testing
- [ ] App builds successfully in Xcode
- [ ] App runs on physical device
- [ ] Firebase connection works
- [ ] All features function correctly

### Release Build Testing
- [ ] Release build compiles without errors
- [ ] No debug logs in release
- [ ] Performance is acceptable
- [ ] Memory usage is reasonable

## 🚀 Final Upload Steps

1. **Archive**: Product → Archive in Xcode
2. **Validate**: Click "Validate App" in Organizer
3. **Upload**: Click "Distribute App" → "App Store Connect"
4. **Monitor**: Check App Store Connect for processing status
5. **TestFlight**: Add testers once processing completes

## 📞 Support

If you encounter issues:
1. Check Xcode build logs
2. Verify Apple Developer account status
3. Ensure all certificates are valid
4. Check App Store Connect for app status

---

**Last Updated**: $(date)
**App Version**: 1.0.0+3
**Bundle ID**: com.mchoudhury.wandastaff
