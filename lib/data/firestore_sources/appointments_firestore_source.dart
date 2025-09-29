import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/appointment_model.dart';

class AppointmentsFirestoreSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get appointments for a specific staff member
  Future<List<AppointmentModel>> getAppointmentsForStaff(
    String staffId, {
    String? businessId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      print('🔍 APPOINTMENTS: Getting appointments for staff: $staffId');
      
      // Simplified query to avoid composite index requirement
      // We'll filter by staffId only and do client-side filtering for dates
      Query query = _firestore.collection('appointments')
          .where('staffId', isEqualTo: staffId);

      final querySnapshot = await query.get();
      
      print('📄 APPOINTMENTS: Found ${querySnapshot.docs.length} appointments');

      final appointments = <AppointmentModel>[];
      
      for (final doc in querySnapshot.docs) {
        try {
          final data = doc.data() as Map<String, dynamic>;
          final convertedData = _convertFirestoreData(data);
          convertedData['id'] = doc.id;
          
          final appointment = AppointmentModel.fromJson(convertedData);
          
          // Client-side filtering for business ID
          if (businessId != null && appointment.businessId != businessId) {
            continue;
          }
          
          // Client-side filtering for date range
          if (startDate != null && appointment.appointmentDate != null && appointment.appointmentDate!.isBefore(startDate)) {
            continue;
          }
          
          if (endDate != null && appointment.appointmentDate != null && appointment.appointmentDate!.isAfter(endDate)) {
            continue;
          }
          
          // Skip appointments without valid dates for date-filtered queries
          if ((startDate != null || endDate != null) && appointment.appointmentDate == null) {
            continue;
          }
          
          appointments.add(appointment);
          print('✅ APPOINTMENTS: Added appointment for ${appointment.clientName ?? "Unknown"} at ${appointment.startTime ?? "No time"}');
        } catch (e) {
          print('❌ APPOINTMENTS: Error parsing appointment ${doc.id}: $e');
          print('❌ APPOINTMENTS: Raw document data: ${doc.data()}');
        }
      }

      // Sort by appointment date (handle nulls)
      appointments.sort((a, b) {
        if (a.appointmentDate == null && b.appointmentDate == null) return 0;
        if (a.appointmentDate == null) return 1;
        if (b.appointmentDate == null) return -1;
        return a.appointmentDate!.compareTo(b.appointmentDate!);
      });

      print('🎯 APPOINTMENTS: Returning ${appointments.length} appointments after filtering');
      return appointments;
      
    } catch (e) {
      print('❌ APPOINTMENTS: Error getting appointments: $e');
      throw Exception('Failed to get appointments: $e');
    }
  }

  /// Get today's appointments for a staff member
  Future<List<AppointmentModel>> getTodaysAppointments(String staffId, {String? businessId}) async {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);
    
    print('📅 APPOINTMENTS: Getting today\'s appointments for $staffId');
    print('📅 APPOINTMENTS: Date range: ${startOfDay.toIso8601String()} to ${endOfDay.toIso8601String()}');
    
    return getAppointmentsForStaff(
      staffId,
      businessId: businessId,
      startDate: startOfDay,
      endDate: endOfDay,
    );
  }

  /// Get this week's appointments for a staff member
  Future<AppointmentModel?> getAppointmentById(String documentId) async {
    try {
      print('🔍 APPOINTMENTS: Getting specific appointment: $documentId');
      
      final doc = await _firestore.collection('appointments').doc(documentId).get();
      
      if (!doc.exists) {
        print('❌ APPOINTMENTS: Document $documentId does not exist');
        return null;
      }
      
      final data = doc.data()!;
      print('📋 APPOINTMENTS: Raw document data for $documentId:');
      print('📋 APPOINTMENTS: $data');
      
      try {
        final convertedData = _convertFirestoreData(data);
        convertedData['id'] = doc.id;
        
        print('📋 APPOINTMENTS: Converted data:');
        print('📋 APPOINTMENTS: $convertedData');
        
        final appointment = AppointmentModel.fromJson(convertedData);
        print('✅ APPOINTMENTS: Successfully parsed appointment for ${appointment.clientName ?? "Unknown"}');
        print('✅ APPOINTMENTS: Staff ID: ${appointment.staffId}');
        print('✅ APPOINTMENTS: Appointment Date: ${appointment.appointmentDate}');
        print('✅ APPOINTMENTS: Start Time: ${appointment.startTime}');
        
        return appointment;
      } catch (e) {
        print('❌ APPOINTMENTS: Error parsing specific appointment: $e');
        return null;
      }
    } catch (e) {
      print('❌ APPOINTMENTS: Error getting specific appointment: $e');
      return null;
    }
  }

  /// Test method to get all appointments without filtering (for debugging)
  Future<List<AppointmentModel>> getAllAppointmentsInCollection() async {
    try {
      print('🧪 APPOINTMENTS: Getting ALL appointments in collection for debugging');
      
      final querySnapshot = await _firestore.collection('appointments').get();
      
      print('📄 APPOINTMENTS: Found ${querySnapshot.docs.length} total appointments in collection');

      final appointments = <AppointmentModel>[];
      
      for (final doc in querySnapshot.docs) {
        try {
          final data = doc.data();
          print('📋 APPOINTMENTS: Document ${doc.id} data: $data');
          
          final convertedData = _convertFirestoreData(data);
          convertedData['id'] = doc.id;
          
          final appointment = AppointmentModel.fromJson(convertedData);
          appointments.add(appointment);
          
          print('✅ APPOINTMENTS: Successfully parsed appointment for ${appointment.clientName}');
        } catch (e) {
          print('❌ APPOINTMENTS: Error parsing appointment ${doc.id}: $e');
          print('❌ APPOINTMENTS: Raw data: ${doc.data()}');
        }
      }

      print('🎯 APPOINTMENTS: Total parsed appointments: ${appointments.length}');
      return appointments;
      
    } catch (e) {
      print('❌ APPOINTMENTS: Error getting all appointments: $e');
      return [];
    }
  }

  /// Get this week's appointments for a staff member
  Future<List<AppointmentModel>> getThisWeekAppointments(String staffId, {String? businessId}) async {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final startOfWeekDay = DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day);
    final endOfWeek = startOfWeekDay.add(const Duration(days: 6, hours: 23, minutes: 59, seconds: 59));
    
    return getAppointmentsForStaff(
      staffId,
      businessId: businessId,
      startDate: startOfWeekDay,
      endDate: endOfWeek,
    );
  }

  /// Get all appointments for a staff member (with reasonable limit)
  Future<List<AppointmentModel>> getAllAppointments(String staffId, {String? businessId}) async {
    final now = DateTime.now();
    final monthsAgo = now.subtract(const Duration(days: 90)); // Last 3 months
    final monthsAhead = now.add(const Duration(days: 90)); // Next 3 months
    
    return getAppointmentsForStaff(
      staffId,
      businessId: businessId,
      startDate: monthsAgo,
      endDate: monthsAhead,
    );
  }

  /// Get appointment statistics for a staff member
  Future<Map<String, int>> getAppointmentStats(String staffId, {String? businessId, DateTime? date}) async {
    try {
      final targetDate = date ?? DateTime.now();
      final startOfDay = DateTime(targetDate.year, targetDate.month, targetDate.day);
      final endOfDay = DateTime(targetDate.year, targetDate.month, targetDate.day, 23, 59, 59);
      
      final appointments = await getAppointmentsForStaff(
        staffId,
        businessId: businessId,
        startDate: startOfDay,
        endDate: endOfDay,
      );

      final stats = <String, int>{
        'total': appointments.length,
        'confirmed': 0,
        'completed': 0,
        'pending': 0,
        'cancelled': 0,
        'inProgress': 0,
        'noShow': 0,
      };

      for (final appointment in appointments) {
        switch (appointment.status) {
          case AppointmentStatus.confirmed:
            stats['confirmed'] = stats['confirmed']! + 1;
            break;
          case AppointmentStatus.completed:
            stats['completed'] = stats['completed']! + 1;
            break;
          case AppointmentStatus.pending:
            stats['pending'] = stats['pending']! + 1;
            break;
          case AppointmentStatus.cancelled:
            stats['cancelled'] = stats['cancelled']! + 1;
            break;
          case AppointmentStatus.inProgress:
            stats['inProgress'] = stats['inProgress']! + 1;
            break;
          case AppointmentStatus.noShow:
            stats['noShow'] = stats['noShow']! + 1;
            break;
        }
      }

      return stats;
    } catch (e) {
      print('❌ APPOINTMENTS: Error getting stats: $e');
      return {
        'total': 0,
        'confirmed': 0,
        'completed': 0,
        'pending': 0,
        'cancelled': 0,
        'inProgress': 0,
        'noShow': 0,
      };
    }
  }

  /// Calculate total revenue for appointments
  Future<double> calculateRevenue(String staffId, {String? businessId, DateTime? date}) async {
    try {
      final targetDate = date ?? DateTime.now();
      final startOfDay = DateTime(targetDate.year, targetDate.month, targetDate.day);
      final endOfDay = DateTime(targetDate.year, targetDate.month, targetDate.day, 23, 59, 59);
      
      final appointments = await getAppointmentsForStaff(
        staffId,
        businessId: businessId,
        startDate: startOfDay,
        endDate: endOfDay,
      );

      double totalRevenue = 0.0;
      for (final appointment in appointments) {
        if (appointment.status == AppointmentStatus.completed && appointment.totalPrice != null) {
          totalRevenue += appointment.totalPrice!;
        }
      }

      return totalRevenue;
    } catch (e) {
      print('❌ APPOINTMENTS: Error calculating revenue: $e');
      return 0.0;
    }
  }

  /// Convert Firestore data back to model-compatible format
  Map<String, dynamic> _convertFirestoreData(Map<String, dynamic> firestoreData) {
    final converted = <String, dynamic>{};
    
    for (final entry in firestoreData.entries) {
      final key = entry.key;
      final value = entry.value;
      
      if (value is Timestamp) {
        // Convert Timestamp to DateTime ISO string for JSON parsing
        converted[key] = value.toDate().toIso8601String();
      } else if (key == 'status' && value is String) {
        // Ensure status enum values are correct
        switch (value) {
          case 'Pending':
          case 'PENDING':
            converted[key] = 'pending';
            break;
          case 'Confirmed':
          case 'CONFIRMED':
            converted[key] = 'confirmed';
            break;
          case 'In Progress':
          case 'IN_PROGRESS':
          case 'inProgress':
            converted[key] = 'in_progress';
            break;
          case 'Completed':
          case 'COMPLETED':
            converted[key] = 'completed';
            break;
          case 'Cancelled':
          case 'CANCELLED':
            converted[key] = 'cancelled';
            break;
          case 'No Show':
          case 'NO_SHOW':
          case 'noShow':
            converted[key] = 'no_show';
            break;
          default:
            converted[key] = value.toLowerCase();
            break;
        }
      } else {
        // Keep other values as-is
        converted[key] = value;
      }
    }
    
    // Handle document structure differences
    // If appointmentDate is missing but startTime exists, use startTime date as appointmentDate
    if (!converted.containsKey('appointmentDate') && converted.containsKey('startTime')) {
      converted['appointmentDate'] = converted['startTime'];
      print('📅 APPOINTMENTS: Using startTime as appointmentDate');
    }
    
    // Handle clientId -> clientName mapping (for now, use clientId as placeholder)
    if (converted.containsKey('clientId') && !converted.containsKey('clientName')) {
      converted['clientName'] = 'Client ${converted['clientId']}';
      print('👤 APPOINTMENTS: Using clientId as placeholder clientName');
    }
    
    // Handle serviceId -> service mapping (for now, use serviceId as placeholder)
    if (converted.containsKey('serviceId') && !converted.containsKey('service')) {
      converted['service'] = 'Service ${converted['serviceId']}';
      print('🔧 APPOINTMENTS: Using serviceId as placeholder service');
    }
    
    return converted;
  }
}
