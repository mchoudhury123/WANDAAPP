import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../lib/firebase_options.dart';

Future<void> main() async {
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;

  print('🌱 Seeding holiday requests data...');

  try {
    // Get the current user's staff ID (you'll need to replace this with actual staff ID)
    // For now, we'll use a placeholder staff ID
    const String staffId = 'your-staff-id-here'; // Replace with actual staff ID
    
    // Create sample holiday requests
    final now = DateTime.now();
    final holidayRequests = [
      {
        'staffId': staffId,
        'staffName': 'John Doe',
        'startDate': Timestamp.fromDate(now.add(const Duration(days: 30))), // 30 days from now
        'endDate': Timestamp.fromDate(now.add(const Duration(days: 35))), // 35 days from now
        'reason': 'Family vacation - visiting relatives in another country',
        'status': 'pending',
        'createdAt': Timestamp.now(),
        'updatedAt': Timestamp.now(),
      },
      {
        'staffId': staffId,
        'staffName': 'John Doe',
        'startDate': Timestamp.fromDate(now.add(const Duration(days: 60))), // 60 days from now
        'endDate': Timestamp.fromDate(now.add(const Duration(days: 62))), // 62 days from now
        'reason': 'Medical appointment - annual health checkup',
        'status': 'approved',
        'managerNotes': 'Approved - medical appointment is important',
        'createdAt': Timestamp.now(),
        'updatedAt': Timestamp.now(),
      },
      {
        'staffId': staffId,
        'staffName': 'John Doe',
        'startDate': Timestamp.fromDate(now.add(const Duration(days: 90))), // 90 days from now
        'endDate': Timestamp.fromDate(now.add(const Duration(days: 95))), // 95 days from now
        'reason': 'Personal emergency - need to attend to family matter',
        'status': 'rejected',
        'managerNotes': 'Rejected - insufficient notice period',
        'createdAt': Timestamp.now(),
        'updatedAt': Timestamp.now(),
      },
    ];

    // Add holiday requests to Firestore
    for (int i = 0; i < holidayRequests.length; i++) {
      final requestData = holidayRequests[i];
      await firestore.collection('holidayRequests').add(requestData);
      print('✅ Added holiday request ${i + 1}: ${requestData['startDate']} - ${requestData['endDate']} (${requestData['status']})');
    }

    print('🎉 Successfully seeded ${holidayRequests.length} holiday requests!');
    print('📝 Note: Make sure to replace "your-staff-id-here" with the actual staff ID from your staff collection');
    
  } catch (e) {
    print('❌ Error seeding holiday requests: $e');
  }
}
