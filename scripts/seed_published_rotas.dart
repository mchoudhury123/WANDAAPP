import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../lib/firebase_options.dart';

void main() async {
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;

  print('🌱 Starting to seed published rota data...');

  try {
    // Get the first staff member from the database
    final staffSnapshot = await firestore.collection('staff').limit(1).get();
    if (staffSnapshot.docs.isEmpty) {
      print('❌ No staff found. Please create a staff member first.');
      return;
    }
    final staffId = staffSnapshot.docs.first.id;
    final staffData = staffSnapshot.docs.first.data();
    final staffName = '${staffData['firstName'] ?? ''} ${staffData['lastName'] ?? ''}'.trim();
    
    // Get a worksite ID (assuming you have worksites from the previous seed)
    final worksitesSnapshot = await firestore.collection('worksites').limit(1).get();
    if (worksitesSnapshot.docs.isEmpty) {
      print('❌ No worksites found. Please run the main seed_data.dart first.');
      return;
    }
    final worksiteId = worksitesSnapshot.docs.first.id;
    final worksiteName = worksitesSnapshot.docs.first.data()['name'] ?? 'Unknown Location';

    print('📍 Using worksite: $worksiteName ($worksiteId)');

    // Create sample published rotas for the next 7 days
    final now = DateTime.now();
    final rotas = <Map<String, dynamic>>[];

    for (int i = 0; i < 7; i++) {
      final date = now.add(Duration(days: i));
      
      // Skip weekends for this example
      if (date.weekday == DateTime.saturday || date.weekday == DateTime.sunday) {
        continue;
      }

      // Create morning shift (9 AM - 5 PM)
      rotas.add({
        'staffId': staffId,
        'locationId': worksiteId,
        'locationName': worksiteName,
        'staffName': staffName.isEmpty ? 'Sample Staff' : staffName,
        'start': Timestamp.fromDate(DateTime(date.year, date.month, date.day, 9, 0)),
        'end': Timestamp.fromDate(DateTime(date.year, date.month, date.day, 17, 0)),
        'status': i < 2 ? 'confirmed' : 'scheduled',
        'notes': i < 2 ? 'Confirmed shift' : 'Pending confirmation',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // Create evening shift (6 PM - 10 PM) for some days
      if (i % 2 == 0) {
        rotas.add({
          'staffId': staffId,
          'locationId': worksiteId,
          'locationName': worksiteName,
          'staffName': staffName.isEmpty ? 'Sample Staff' : staffName,
          'start': Timestamp.fromDate(DateTime(date.year, date.month, date.day, 18, 0)),
          'end': Timestamp.fromDate(DateTime(date.year, date.month, date.day, 22, 0)),
          'status': 'scheduled',
          'notes': 'Evening shift',
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }
    }

    // Add some shifts for next month
    final nextMonth = DateTime(now.year, now.month + 1, 1);
    for (int i = 0; i < 5; i++) {
      final date = nextMonth.add(Duration(days: i));
      
      if (date.weekday == DateTime.saturday || date.weekday == DateTime.sunday) {
        continue;
      }

      rotas.add({
        'staffId': staffId,
        'locationId': worksiteId,
        'locationName': worksiteName,
        'staffName': staffName.isEmpty ? 'Sample Staff' : staffName,
        'start': Timestamp.fromDate(DateTime(date.year, date.month, date.day, 9, 0)),
        'end': Timestamp.fromDate(DateTime(date.year, date.month, date.day, 17, 0)),
        'status': 'scheduled',
        'notes': 'Next month shift',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }

    // Batch write all rotas
    final batch = firestore.batch();
    for (final rota in rotas) {
      final docRef = firestore.collection('published_rotas').doc();
      batch.set(docRef, rota);
    }

    await batch.commit();

    print('✅ Created ${rotas.length} published rota entries');
    print('📅 Rotas created for:');
    for (final rota in rotas) {
      final start = (rota['start'] as Timestamp).toDate();
      final end = (rota['end'] as Timestamp).toDate();
      print('   - ${start.day}/${start.month}/${start.year} ${start.hour}:${start.minute.toString().padLeft(2, '0')} - ${end.hour}:${end.minute.toString().padLeft(2, '0')} (${rota['status']})');
    }

    print('\n🎉 Published rota data seeded successfully!');
    print('📱 You can now test the schedule screen with real data.');

  } catch (e) {
    print('❌ Error seeding published rota data: $e');
  }
}
