import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../lib/firebase_options.dart';

void main() async {
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;

  print('👤 Creating test staff user...');

  try {
    // Create a test staff user with password
    const staffId = 'test-staff-001';
    
    await firestore.collection('staff').doc(staffId).set({
      'role': 'staff',
      'active': true,
      'defaultWorksiteId': 'test-worksite-001',
      'displayName': 'Test Staff',
      'firstName': 'John',
      'lastName': 'Doe',
      'email': 'test@example.com',
      'phone': '+974 1234 5678',
      'password': 'password123', // Store password for custom auth
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    print('✅ Created test staff user: $staffId');
    print('📧 Email: test@example.com');
    print('🔑 Password: password123');
    print('');
    print('🎉 You can now test the app with these credentials!');

  } catch (e) {
    print('❌ Error creating test staff: $e');
  }
}
