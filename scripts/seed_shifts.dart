import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../lib/firebase_options.dart';

Future<void> main() async {
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;

  print('🌱 Seeding shifts data...');

  try {
    // Get the current user's staff ID (you'll need to replace this with actual staff ID)
    // For now, we'll use a placeholder staff ID
    const String staffId = 'your-staff-id-here'; // Replace with actual staff ID
    
    // Create sample shifts
    final now = DateTime.now();
    final shifts = [
      {
        'staffId': staffId,
        'locationId': 'doha-mall-location',
        'start': Timestamp.fromDate(now.add(const Duration(days: 1, hours: 9))), // Tomorrow 9 AM
        'end': Timestamp.fromDate(now.add(const Duration(days: 1, hours: 17))), // Tomorrow 5 PM
        'status': 'confirmed',
        'notes': 'Regular shift at Doha Mall',
        'createdAt': Timestamp.now(),
        'updatedAt': Timestamp.now(),
      },
      {
        'staffId': staffId,
        'locationId': 'city-center-location',
        'start': Timestamp.fromDate(now.add(const Duration(days: 3, hours: 10))), // Day after tomorrow 10 AM
        'end': Timestamp.fromDate(now.add(const Duration(days: 3, hours: 18))), // Day after tomorrow 6 PM
        'status': 'scheduled',
        'notes': 'Shift at City Center location',
        'createdAt': Timestamp.now(),
        'updatedAt': Timestamp.now(),
      },
      {
        'staffId': staffId,
        'locationId': 'doha-mall-location',
        'start': Timestamp.fromDate(now.add(const Duration(days: 5, hours: 8))), // Friday 8 AM
        'end': Timestamp.fromDate(now.add(const Duration(days: 5, hours: 16))), // Friday 4 PM
        'status': 'confirmed',
        'notes': 'Early morning shift',
        'createdAt': Timestamp.now(),
        'updatedAt': Timestamp.now(),
      },
      {
        'staffId': staffId,
        'locationId': 'city-center-location',
        'start': Timestamp.fromDate(now.add(const Duration(days: 7, hours: 11))), // Sunday 11 AM
        'end': Timestamp.fromDate(now.add(const Duration(days: 7, hours: 19))), // Sunday 7 PM
        'status': 'scheduled',
        'notes': 'Weekend shift',
        'createdAt': Timestamp.now(),
        'updatedAt': Timestamp.now(),
      },
    ];

    // Add shifts to Firestore
    for (int i = 0; i < shifts.length; i++) {
      final shiftData = shifts[i];
      await firestore.collection('shifts').add(shiftData);
      print('✅ Added shift ${i + 1}: ${shiftData['start']} - ${shiftData['end']}');
    }

    print('🎉 Successfully seeded ${shifts.length} shifts!');
    print('📝 Note: Make sure to replace "your-staff-id-here" with the actual staff ID from your staff collection');
    
  } catch (e) {
    print('❌ Error seeding shifts: $e');
  }
}
