import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/weekly_rota_model.dart';

class WeeklyRotasFirestoreSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get upcoming shifts - SIMPLE WORKING VERSION
  Future<List<IndividualShiftModel>> getUpcomingShifts(String staffId, {int limit = 3}) async {
    print('🔍 GETTING SHIFTS FOR: "$staffId"');
    
    try {
      final querySnapshot = await _firestore.collection('published_rotas').get();
      
      print('📄 FOUND ${querySnapshot.docs.length} DOCUMENTS');
      final shifts = <IndividualShiftModel>[];
      
      for (final doc in querySnapshot.docs) {
        print('📋 PROCESSING: ${doc.id}');
        final data = doc.data();
        
        // Get startDate from document level (not from individual staff rota)
        final documentStartDate = data['startDate'] as String?;
        print('📅 DOCUMENT START DATE: $documentStartDate');
        
        final staffRotas = data['staffRotas'] as List?;
        if (staffRotas == null) continue;
        
        print('👥 FOUND ${staffRotas.length} STAFF ROTAS');
        
        for (final staffRota in staffRotas) {
          final rota = staffRota as Map<String, dynamic>;
          final rotaStaffId = rota['staffId'] as String;
          
          print('👤 CHECKING: "$rotaStaffId" == "$staffId"');
          
          if (rotaStaffId == staffId) {
            print('✅ MATCH FOUND!');
            
            final schedules = rota['schedules'] as List?;
            if (schedules == null) continue;
            
            // Try to get startDate from staff rota first, then fallback to document level
            final rotaStartDate = rota['startDate'] as String?;
            final startDate = rotaStartDate ?? documentStartDate;
            print('📅 USING START DATE: $startDate (from ${rotaStartDate != null ? "rota" : "document"})');
            
            for (final schedule in schedules) {
              final sched = schedule as Map<String, dynamic>;
              final day = sched['day'] as String?;
              final isWorking = sched['isWorking'] as bool?;
              final startTime = sched['startTime'] as String?;
              final endTime = sched['endTime'] as String?;
              
              print('📅 DAY: $day, WORKING: $isWorking, TIME: $startTime-$endTime');
              
              if (day != null && isWorking == true && startTime != null && endTime != null) {
                print('🚀 PROCESSING WORKING DAY: $day');
                
                if (startDate != null) {
                  try {
                    final weekStart = DateTime.parse(startDate);
                    print('📅 WEEK START: $weekStart');
                    
                    final shiftDate = _calculateDateForDay(weekStart, day);
                    print('📅 SHIFT DATE: $shiftDate');
                    
                    final shiftStart = DateTime(shiftDate.year, shiftDate.month, shiftDate.day, 
                      int.parse(startTime.split(':')[0]), 
                      int.parse(startTime.split(':')[1]));
                    final shiftEnd = DateTime(shiftDate.year, shiftDate.month, shiftDate.day, 
                      int.parse(endTime.split(':')[0]), 
                      int.parse(endTime.split(':')[1]));
                    
                    shifts.add(IndividualShiftModel(
                      staffId: staffId,
                      start: shiftStart,
                      end: shiftEnd,
                      status: 'scheduled',
                      locationName: 'Main Location',
                      notes: '$day $startTime-$endTime',
                    ));
                    
                    print('✅ ADDED SHIFT: $day on ${shiftDate.day}/${shiftDate.month}/${shiftDate.year}');
                  } catch (e) {
                    print('❌ DATE ERROR FOR $day: $e');
                    print('❌ START DATE WAS: $startDate');
                  }
                } else {
                  print('❌ NO START DATE FOR $day');
                }
              }
            }
          }
        }
      }
      
      // Sort by date (closest first) and show ALL shifts found
      shifts.sort((a, b) => a.start.compareTo(b.start));
      
      print('🎯 ALL SHIFTS FOUND:');
      for (int i = 0; i < shifts.length; i++) {
        final shift = shifts[i];
        print('   ${i + 1}. ${shift.start.day}/${shift.start.month}/${shift.start.year} - ${shift.notes}');
      }
      
      // Filter out past shifts (only show future/today shifts)
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day); // Start of today
      final futureShifts = shifts.where((shift) {
        final shiftDate = DateTime(shift.start.year, shift.start.month, shift.start.day);
        final isFutureOrToday = shiftDate.isAtSameMomentAs(today) || shiftDate.isAfter(today);
        return isFutureOrToday;
      }).toList();
      
      print('🗓️ FUTURE SHIFTS (after filtering past dates):');
      for (int i = 0; i < futureShifts.length; i++) {
        final shift = futureShifts[i];
        print('   ${i + 1}. ${shift.start.day}/${shift.start.month}/${shift.start.year} - ${shift.notes}');
      }
      
      final limitedShifts = futureShifts.take(limit).toList();
      print('🎯 RETURNING ${limitedShifts.length} UPCOMING SHIFTS (limited by $limit)');
      return limitedShifts;
      
    } catch (e) {
      print('❌ ERROR: $e');
      return [];
    }
  }

  Future<IndividualShiftModel?> getNextShift(String staffId) async {
    final shifts = await getUpcomingShifts(staffId, limit: 1);
    return shifts.isNotEmpty ? shifts.first : null;
  }

  Future<List<IndividualShiftModel>> getShiftsForMonth(String staffId, DateTime month) async {
    print('🗓️ GETTING MONTHLY SHIFTS FOR: $staffId (${month.month}/${month.year})');
    
    try {
      // Get all shifts first (no date filtering)
      final querySnapshot = await _firestore.collection('published_rotas').get();
      
      print('📄 FOUND ${querySnapshot.docs.length} DOCUMENTS FOR MONTHLY');
      final shifts = <IndividualShiftModel>[];
      
      for (final doc in querySnapshot.docs) {
        final data = doc.data();
        
        final documentStartDate = data['startDate'] as String?;
        final staffRotas = data['staffRotas'] as List?;
        if (staffRotas == null) continue;
        
        for (final staffRota in staffRotas) {
          final rota = staffRota as Map<String, dynamic>;
          final rotaStaffId = rota['staffId'] as String;
          
          if (rotaStaffId == staffId) {
            final schedules = rota['schedules'] as List?;
            if (schedules == null) continue;
            
            final rotaStartDate = rota['startDate'] as String?;
            final startDate = rotaStartDate ?? documentStartDate;
            
            if (startDate != null) {
              for (final schedule in schedules) {
                final sched = schedule as Map<String, dynamic>;
                final day = sched['day'] as String?;
                final isWorking = sched['isWorking'] as bool?;
                final startTime = sched['startTime'] as String?;
                final endTime = sched['endTime'] as String?;
                
                if (day != null && isWorking == true && startTime != null && endTime != null) {
                  try {
                    final weekStart = DateTime.parse(startDate);
                    final shiftDate = _calculateDateForDay(weekStart, day);
                    
                    // Only include shifts from the requested month
                    if (shiftDate.year == month.year && shiftDate.month == month.month) {
                      final shiftStart = DateTime(shiftDate.year, shiftDate.month, shiftDate.day, 
                        int.parse(startTime.split(':')[0]), 
                        int.parse(startTime.split(':')[1]));
                      final shiftEnd = DateTime(shiftDate.year, shiftDate.month, shiftDate.day, 
                        int.parse(endTime.split(':')[0]), 
                        int.parse(endTime.split(':')[1]));
                      
                      shifts.add(IndividualShiftModel(
                        staffId: staffId,
                        start: shiftStart,
                        end: shiftEnd,
                        status: 'scheduled',
                        locationName: 'Main Location',
                        notes: '$day $startTime-$endTime',
                      ));
                      
                      print('📅 MONTHLY: Added ${shiftDate.day}/${shiftDate.month} - $day');
                    }
                  } catch (e) {
                    print('❌ MONTHLY ERROR: $e');
                  }
                }
              }
            }
          }
        }
      }
      
      shifts.sort((a, b) => a.start.compareTo(b.start));
      print('🎯 MONTHLY: Returning ${shifts.length} shifts for ${month.month}/${month.year}');
      return shifts;
      
    } catch (e) {
      print('❌ MONTHLY ERROR: $e');
      return [];
    }
  }
  
  /// Calculate the actual date for a given day name relative to week start
  DateTime _calculateDateForDay(DateTime weekStart, String dayName) {
    final dayLower = dayName.toLowerCase();
    int daysFromStart;
    
    final weekStartDayOfWeek = weekStart.weekday; // 1=Monday, 7=Sunday
    
    // Map the day name to days from the start date
    switch (dayLower) {
      case 'sunday':
        daysFromStart = (7 - weekStartDayOfWeek) % 7;
        break;
      case 'monday':
        daysFromStart = (1 - weekStartDayOfWeek) % 7;
        if (daysFromStart < 0) daysFromStart += 7;
        break;
      case 'tuesday':
        daysFromStart = (2 - weekStartDayOfWeek) % 7;
        if (daysFromStart < 0) daysFromStart += 7;
        break;
      case 'wednesday':
        daysFromStart = (3 - weekStartDayOfWeek) % 7;
        if (daysFromStart < 0) daysFromStart += 7;
        break;
      case 'thursday':
        daysFromStart = (4 - weekStartDayOfWeek) % 7;
        if (daysFromStart < 0) daysFromStart += 7;
        break;
      case 'friday':
        daysFromStart = (5 - weekStartDayOfWeek) % 7;
        if (daysFromStart < 0) daysFromStart += 7;
        break;
      case 'saturday':
        daysFromStart = (6 - weekStartDayOfWeek) % 7;
        if (daysFromStart < 0) daysFromStart += 7;
        break;
      default:
        daysFromStart = 0;
        break;
    }
    
    final actualDate = weekStart.add(Duration(days: daysFromStart));
    return actualDate;
  }
}