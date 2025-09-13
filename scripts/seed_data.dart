import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../lib/firebase_options.dart';

void main() async {
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;

  print('🌱 Starting to seed sample data...');

  try {
    // 1. Create worksites
    print('📍 Creating worksites...');
    
    final worksite1 = await firestore.collection('worksites').add({
      'name': 'Doha City Center',
      'geo': {
        'lat': 25.2854,
        'lng': 51.5310,
        'accuracy': 10.0,
      },
      'radiusMeters': 100.0,
      'address': 'Doha City Center, Qatar',
      'description': 'Main salon location in Doha City Center',
      'active': true,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    final worksite2 = await firestore.collection('worksites').add({
      'name': 'West Bay Branch',
      'geo': {
        'lat': 25.3209,
        'lng': 51.5304,
        'accuracy': 10.0,
      },
      'radiusMeters': 80.0,
      'address': 'West Bay, Doha, Qatar',
      'description': 'West Bay branch location',
      'active': true,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    print('✅ Created worksites: ${worksite1.id}, ${worksite2.id}');

    // 2. Create staff user (you'll need to create this user in Firebase Auth first)
    print('👤 Creating staff user...');
    
    // Note: You need to create the user in Firebase Auth first with email/password
    // Then use that UID here
    const staffId = 'REPLACE_WITH_ACTUAL_STAFF_UID'; // Replace with actual UID from Firebase Auth
    
    await firestore.collection('staff').doc(staffId).set({
      'role': 'staff',
      'active': true,
      'defaultWorksiteId': worksite1.id,
      'displayName': 'John Doe',
      'email': 'john.doe@example.com',
      'phone': '+974 1234 5678',
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    print('✅ Created staff user: $staffId');

    // 3. Create shifts
    print('📅 Creating shifts...');
    
    final now = DateTime.now();
    final shifts = [
      {
        'staffId': staffId,
        'locationId': worksite1.id,
        'start': Timestamp.fromDate(now.add(const Duration(days: 1, hours: 9))),
        'end': Timestamp.fromDate(now.add(const Duration(days: 1, hours: 17))),
        'status': 'scheduled',
        'notes': 'Regular shift',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'staffId': staffId,
        'locationId': worksite1.id,
        'start': Timestamp.fromDate(now.add(const Duration(days: 2, hours: 9))),
        'end': Timestamp.fromDate(now.add(const Duration(days: 2, hours: 17))),
        'status': 'scheduled',
        'notes': 'Regular shift',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'staffId': staffId,
        'locationId': worksite2.id,
        'start': Timestamp.fromDate(now.add(const Duration(days: 3, hours: 10))),
        'end': Timestamp.fromDate(now.add(const Duration(days: 3, hours: 18))),
        'status': 'scheduled',
        'notes': 'West Bay branch shift',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'staffId': staffId,
        'locationId': worksite1.id,
        'start': Timestamp.fromDate(now.add(const Duration(days: 4, hours: 9))),
        'end': Timestamp.fromDate(now.add(const Duration(days: 4, hours: 17))),
        'status': 'scheduled',
        'notes': 'Regular shift',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
    ];

    for (final shiftData in shifts) {
      await firestore.collection('shifts').add(shiftData);
    }

    print('✅ Created ${shifts.length} shifts');

    // 4. Create payroll records
    print('💰 Creating payroll records...');
    
    final payrollRecords = [
      {
        'staffId': staffId,
        'periodStart': Timestamp.fromDate(DateTime(now.year, now.month - 1, 1)),
        'periodEnd': Timestamp.fromDate(DateTime(now.year, now.month - 1, 28)),
        'gross': 3000.0,
        'net': 2700.0,
        'commission': 300.0,
        'tips': 200.0,
        'deductions': 500.0,
        'currency': 'QAR',
        'status': 'paid',
        'payslipUrl': 'https://example.com/payslip1.pdf',
        'notes': 'February 2024 payroll',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'staffId': staffId,
        'periodStart': Timestamp.fromDate(DateTime(now.year, now.month - 2, 1)),
        'periodEnd': Timestamp.fromDate(DateTime(now.year, now.month - 2, 29)),
        'gross': 3200.0,
        'net': 2880.0,
        'commission': 350.0,
        'tips': 250.0,
        'deductions': 520.0,
        'currency': 'QAR',
        'status': 'paid',
        'payslipUrl': 'https://example.com/payslip2.pdf',
        'notes': 'January 2024 payroll',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'staffId': staffId,
        'periodStart': Timestamp.fromDate(DateTime(now.year, now.month - 3, 1)),
        'periodEnd': Timestamp.fromDate(DateTime(now.year, now.month - 3, 31)),
        'gross': 3100.0,
        'net': 2790.0,
        'commission': 320.0,
        'tips': 180.0,
        'deductions': 510.0,
        'currency': 'QAR',
        'status': 'approved',
        'payslipUrl': null,
        'notes': 'December 2023 payroll',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
    ];

    for (final payrollData in payrollRecords) {
      await firestore.collection('payroll').add(payrollData);
    }

    print('✅ Created ${payrollRecords.length} payroll records');

    print('🎉 Sample data seeding completed successfully!');
    print('');
    print('📝 Next steps:');
    print('1. Create a user in Firebase Auth with email/password');
    print('2. Update the staffId in this script with the actual UID');
    print('3. Run this script again to create the staff document');
    print('4. Deploy Firestore rules: firebase deploy --only firestore:rules');
    print('5. Test the app with the seeded data');

  } catch (e) {
    print('❌ Error seeding data: $e');
  }
}
