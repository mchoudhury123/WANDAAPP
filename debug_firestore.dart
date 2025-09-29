import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  // Initialize Firebase
  await Firebase.initializeApp();
  
  print('=== DEBUGGING FIRESTORE DATABASE ===');
  
  try {
    // Get ALL documents
    final snapshot = await FirebaseFirestore.instance
        .collection('published_rotas')
        .get();
    
    print('Found ${snapshot.docs.length} documents');
    
    for (final doc in snapshot.docs) {
      print('\n--- Document: ${doc.id} ---');
      final data = doc.data();
      
      // Print everything
      print('Full document data:');
      data.forEach((key, value) {
        print('  $key: $value');
      });
      
      // Look for staffRotas specifically
      if (data['staffRotas'] != null) {
        final staffRotas = data['staffRotas'] as List;
        print('\nStaff Rotas (${staffRotas.length} entries):');
        
        for (int i = 0; i < staffRotas.length; i++) {
          final rota = staffRotas[i] as Map<String, dynamic>;
          print('  Staff $i:');
          print('    staffId: "${rota['staffId']}"');
          print('    startDate: "${rota['startDate']}"');
          
          if (rota['schedules'] != null) {
            final schedules = rota['schedules'] as List;
            print('    schedules (${schedules.length} entries):');
            
            for (final schedule in schedules) {
              final sched = schedule as Map<String, dynamic>;
              print('      ${sched['day']}: ${sched['isWorking']} (${sched['startTime']}-${sched['endTime']})');
            }
          }
        }
      }
    }
    
  } catch (e) {
    print('ERROR: $e');
  }
}
