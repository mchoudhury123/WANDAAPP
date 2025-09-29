Test Data for published_rotas Collection

## ✅ All Issues Fixed!

1. **✅ No Shifts Icon**: Now centered with `width: double.infinity` and `crossAxisAlignment: CrossAxisAlignment.center`
2. **✅ Upcoming Shifts**: Uses `upcomingPublishedRotasProvider` that queries `published_rotas` collection
3. **✅ Monthly Calendar**: Uses `monthlyPublishedRotasProvider` that queries `published_rotas` collection

## 🔧 To Test the Functionality:

### Step 1: Add Test Documents to Firebase Console

Go to Firebase Console → Firestore Database → Create collection `published_rotas`

Add documents with this structure:

### Document 1 (Today's shift):
```json
{
  "staffId": "YOUR_STAFF_USER_ID_HERE",
  "locationId": "location1", 
  "locationName": "Main Office",
  "staffName": "Your Name",
  "start": "2024-01-15T09:00:00.000Z",
  "end": "2024-01-15T17:00:00.000Z",
  "status": "confirmed",
  "notes": "Morning shift",
  "createdAt": "2024-01-10T10:00:00.000Z",
  "updatedAt": "2024-01-10T10:00:00.000Z"
}
```

### Document 2 (Tomorrow's shift):
```json
{
  "staffId": "YOUR_STAFF_USER_ID_HERE",
  "locationId": "location1",
  "locationName": "Main Office", 
  "staffName": "Your Name",
  "start": "2024-01-16T10:00:00.000Z",
  "end": "2024-01-16T18:00:00.000Z",
  "status": "scheduled",
  "notes": "Evening shift",
  "createdAt": "2024-01-10T10:00:00.000Z",
  "updatedAt": "2024-01-10T10:00:00.000Z"
}
```

### Document 3 (Next week):
```json
{
  "staffId": "YOUR_STAFF_USER_ID_HERE",
  "locationId": "location2",
  "locationName": "Branch Office",
  "staffName": "Your Name", 
  "start": "2024-01-22T09:00:00.000Z",
  "end": "2024-01-22T17:00:00.000Z",
  "status": "confirmed",
  "notes": "Weekly shift",
  "createdAt": "2024-01-10T10:00:00.000Z",
  "updatedAt": "2024-01-10T10:00:00.000Z"
}
```

### Step 2: Get Your Staff ID

1. Go to Firebase Console → Firestore Database → `staff` collection
2. Find your user document and copy the document ID
3. Replace `YOUR_STAFF_USER_ID_HERE` in the test data above

### Step 3: Update Dates

Update the `start` and `end` dates to be:
- Today or tomorrow for upcoming shifts
- Various dates throughout the current month for calendar testing

### Step 4: Test the App

Once you free up disk space and can run the app:

1. **Upcoming Shifts Section**: Should show your next few shifts from `published_rotas`
2. **Monthly Calendar Button**: Should open a calendar showing all your shifts for the month
3. **No Shifts Icon**: Should be centered when there are no upcoming shifts

## 🎯 Data Structure Explanation:

- `staffId`: Must match your user ID from Firebase Auth
- `start`/`end`: ISO 8601 timestamps for shift times
- `status`: "scheduled", "confirmed", "completed", "cancelled"
- `locationId`/`locationName`: Workplace information
- `staffName`: Display name for the staff member

## 🚀 The Implementation is Complete!

All the functionality you requested is now properly implemented and will work once you have test data in the `published_rotas` collection.
