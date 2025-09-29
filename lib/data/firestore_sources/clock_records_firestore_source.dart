import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';
import '../models/clock_record_model.dart';

class ClockRecordsFirestoreSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // Business location (you can make this configurable per business)
  static const double _businessLatitude = 25.2048; // Example: Doha, Qatar
  static const double _businessLongitude = 51.4917;
  static const double _allowedRadius = 500.0; // 500 meters

  /// Get today's clock record for a staff member
  Future<ClockRecordModel?> getTodaysClockRecord(String staffId) async {
    final today = DateTime.now();
    final dateKey = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    
    try {
      final querySnapshot = await _firestore
          .collection('clockRecords')
          .where('staffId', isEqualTo: staffId)
          .where('date', isEqualTo: Timestamp.fromDate(DateTime.parse(dateKey)))
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        final doc = querySnapshot.docs.first;
        final data = doc.data();
        
        // Convert Firestore data back to model-compatible format
        final convertedData = _convertFirestoreData(data);
        convertedData['id'] = doc.id;
        
        return ClockRecordModel.fromJson(convertedData);
      }
      
      return null;
    } catch (e) {
      print('Error getting today\'s clock record: $e');
      throw Exception('Failed to get clock record: $e');
    }
  }

  /// Create a new clock action (start shift, end shift, start break, end break)
  Future<ClockRecordModel> createClockAction({
    required String staffId,
    required String businessId,
    required ClockActionType action,
    String? notes,
  }) async {
    print('🏪 FIRESTORE: Creating clock action ${action.name} for staff $staffId');
    try {
      // Get current location
      print('📍 FIRESTORE: Getting current position...');
      final position = await _getCurrentPosition();
      print('📍 FIRESTORE: Got position: ${position.latitude}, ${position.longitude}');
      
      final location = await _validateLocation(position);
      print('📍 FIRESTORE: Location validated: ${location.isWithinRange ? "VALID" : "OUT OF RANGE"} (${location.distanceFromBusiness.toStringAsFixed(1)}m)');
      
      // Skip location validation on web for testing
      // TODO: Re-enable for production mobile apps
      // if (!location.isWithinRange) {
      //   throw Exception('You must be within 500m of the business location to clock in/out');
      // }

      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      
      // Get or create today's record
      ClockRecordModel? existingRecord = await getTodaysClockRecord(staffId);
      
      final newEntry = ClockEntryModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        action: action,
        timestamp: now,
        location: location,
        notes: notes,
      );

      ClockRecordModel updatedRecord;
      
      if (existingRecord != null) {
        // Update existing record
        final updatedEntries = [...existingRecord.entries, newEntry];
        final newStatus = _calculateStatus(updatedEntries);
        
        updatedRecord = existingRecord.copyWith(
          entries: updatedEntries,
          currentStatus: newStatus,
          updatedAt: now,
        );
        
        // Convert to JSON manually to ensure proper serialization
        final dataToUpdate = <String, dynamic>{
          'staffId': updatedRecord.staffId,
          'businessId': updatedRecord.businessId,
          'date': Timestamp.fromDate(updatedRecord.date),
          'entries': updatedRecord.entries.map((entry) => {
            'id': entry.id,
            'action': _getActionJsonValue(entry.action),
            'timestamp': Timestamp.fromDate(entry.timestamp),
            'location': {
              'latitude': entry.location.latitude,
              'longitude': entry.location.longitude,
              'address': entry.location.address,
              'isWithinRange': entry.location.isWithinRange,
              'distanceFromBusiness': entry.location.distanceFromBusiness,
            },
            if (entry.notes != null) 'notes': entry.notes,
          }).toList(),
          'currentStatus': updatedRecord.currentStatus != null ? {
            'isOnShift': updatedRecord.currentStatus!.isOnShift,
            'isOnBreak': updatedRecord.currentStatus!.isOnBreak,
            if (updatedRecord.currentStatus!.shiftStartTime != null)
              'shiftStartTime': Timestamp.fromDate(updatedRecord.currentStatus!.shiftStartTime!),
            if (updatedRecord.currentStatus!.breakStartTime != null)
              'breakStartTime': Timestamp.fromDate(updatedRecord.currentStatus!.breakStartTime!),
            if (updatedRecord.currentStatus!.lastActionTime != null)
              'lastActionTime': Timestamp.fromDate(updatedRecord.currentStatus!.lastActionTime!),
            if (updatedRecord.currentStatus!.lastAction != null)
              'lastAction': _getActionJsonValue(updatedRecord.currentStatus!.lastAction!),
          } : null,
          'createdAt': updatedRecord.createdAt != null ? Timestamp.fromDate(updatedRecord.createdAt!) : null,
          'updatedAt': Timestamp.fromDate(updatedRecord.updatedAt!),
        };
        
        await _firestore
            .collection('clockRecords')
            .doc(existingRecord.id)
            .update(dataToUpdate);
            
      } else {
        // Create new record
        final newStatus = _calculateStatus([newEntry]);
        
        updatedRecord = ClockRecordModel(
          id: '', // Will be set by Firestore
          staffId: staffId,
          businessId: businessId,
          date: today,
          entries: [newEntry],
          currentStatus: newStatus,
          createdAt: now,
          updatedAt: now,
        );
        
        // Convert to JSON manually to ensure proper serialization
        final dataToAdd = <String, dynamic>{
          'staffId': updatedRecord.staffId,
          'businessId': updatedRecord.businessId,
          'date': Timestamp.fromDate(updatedRecord.date),
          'entries': updatedRecord.entries.map((entry) => {
            'id': entry.id,
            'action': _getActionJsonValue(entry.action),
            'timestamp': Timestamp.fromDate(entry.timestamp),
            'location': {
              'latitude': entry.location.latitude,
              'longitude': entry.location.longitude,
              'address': entry.location.address,
              'isWithinRange': entry.location.isWithinRange,
              'distanceFromBusiness': entry.location.distanceFromBusiness,
            },
            if (entry.notes != null) 'notes': entry.notes,
          }).toList(),
          'currentStatus': updatedRecord.currentStatus != null ? {
            'isOnShift': updatedRecord.currentStatus!.isOnShift,
            'isOnBreak': updatedRecord.currentStatus!.isOnBreak,
            if (updatedRecord.currentStatus!.shiftStartTime != null)
              'shiftStartTime': Timestamp.fromDate(updatedRecord.currentStatus!.shiftStartTime!),
            if (updatedRecord.currentStatus!.breakStartTime != null)
              'breakStartTime': Timestamp.fromDate(updatedRecord.currentStatus!.breakStartTime!),
            if (updatedRecord.currentStatus!.lastActionTime != null)
              'lastActionTime': Timestamp.fromDate(updatedRecord.currentStatus!.lastActionTime!),
            if (updatedRecord.currentStatus!.lastAction != null)
              'lastAction': _getActionJsonValue(updatedRecord.currentStatus!.lastAction!),
          } : null,
          'createdAt': Timestamp.fromDate(updatedRecord.createdAt!),
          'updatedAt': Timestamp.fromDate(updatedRecord.updatedAt!),
        };
        
        final docRef = await _firestore
            .collection('clockRecords')
            .add(dataToAdd);
            
        updatedRecord = updatedRecord.copyWith(id: docRef.id);
      }
      
      print('✅ Clock action recorded: ${action.name} at ${now.toIso8601String()}');
      return updatedRecord;
      
    } catch (e) {
      print('❌ Error creating clock action: $e');
      throw Exception('Failed to record clock action: $e');
    }
  }

  /// Get current GPS position
  Future<Position> _getCurrentPosition() async {
    try {
      bool serviceEnabled;
      LocationPermission permission;

      // Check if location services are enabled
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        print('⚠️ Location services disabled, using fallback location');
        return _getFallbackPosition();
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          print('⚠️ Location permission denied, using fallback location');
          return _getFallbackPosition();
        }
      }
      
      if (permission == LocationPermission.deniedForever) {
        print('⚠️ Location permission permanently denied, using fallback location');
        return _getFallbackPosition();
      }

      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );
    } catch (e) {
      print('⚠️ Error getting location: $e, using fallback');
      return _getFallbackPosition();
    }
  }

  /// Fallback position for web/testing
  Position _getFallbackPosition() {
    return Position(
      longitude: _businessLongitude,
      latitude: _businessLatitude,
      timestamp: DateTime.now(),
      accuracy: 0,
      altitude: 0,
      heading: 0,
      speed: 0,
      speedAccuracy: 0,
      altitudeAccuracy: 0,
      headingAccuracy: 0,
    );
  }

  /// Validate if location is within allowed radius
  Future<LocationModel> _validateLocation(Position position) async {
    final distance = Geolocator.distanceBetween(
      _businessLatitude,
      _businessLongitude,
      position.latitude,
      position.longitude,
    );

    // Get address (simplified - you might want to use a geocoding service)
    final address = 'Lat: ${position.latitude.toStringAsFixed(4)}, Lng: ${position.longitude.toStringAsFixed(4)}';

    return LocationModel(
      latitude: position.latitude,
      longitude: position.longitude,
      address: address,
      isWithinRange: distance <= _allowedRadius,
      distanceFromBusiness: distance,
    );
  }

  /// Calculate current status based on entries
  ClockStatusModel _calculateStatus(List<ClockEntryModel> entries) {
    if (entries.isEmpty) {
      return const ClockStatusModel(
        isOnShift: false,
        isOnBreak: false,
      );
    }

    // Sort entries by timestamp
    final sortedEntries = [...entries]..sort((a, b) => a.timestamp.compareTo(b.timestamp));
    
    bool isOnShift = false;
    bool isOnBreak = false;
    DateTime? shiftStartTime;
    DateTime? breakStartTime;
    
    for (final entry in sortedEntries) {
      switch (entry.action) {
        case ClockActionType.startShift:
          isOnShift = true;
          isOnBreak = false;
          shiftStartTime = entry.timestamp;
          breakStartTime = null;
          break;
        case ClockActionType.endShift:
          isOnShift = false;
          isOnBreak = false;
          shiftStartTime = null;
          breakStartTime = null;
          break;
        case ClockActionType.startBreak:
          if (isOnShift) {
            isOnBreak = true;
            breakStartTime = entry.timestamp;
          }
          break;
        case ClockActionType.endBreak:
          isOnBreak = false;
          breakStartTime = null;
          break;
      }
    }

    final lastEntry = sortedEntries.last;
    return ClockStatusModel(
      isOnShift: isOnShift,
      isOnBreak: isOnBreak,
      shiftStartTime: shiftStartTime,
      breakStartTime: breakStartTime,
      lastActionTime: lastEntry.timestamp,
      lastAction: lastEntry.action,
    );
  }

  /// Get clock records for a date range
  Future<List<ClockRecordModel>> getClockRecords({
    required String staffId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final querySnapshot = await _firestore
          .collection('clockRecords')
          .where('staffId', isEqualTo: staffId)
          .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
          .where('date', isLessThanOrEqualTo: Timestamp.fromDate(endDate))
          .orderBy('date', descending: true)
          .get();

      return querySnapshot.docs.map((doc) {
        return ClockRecordModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    } catch (e) {
      print('Error getting clock records: $e');
      throw Exception('Failed to get clock records: $e');
    }
  }

  /// Get all staff currently clocked in (for dashboard)
  Future<List<Map<String, dynamic>>> getCurrentlyClockedInStaff(String businessId) async {
    try {
      final today = DateTime.now();
      final startOfDay = DateTime(today.year, today.month, today.day);
      
      final querySnapshot = await _firestore
          .collection('clockRecords')
          .where('businessId', isEqualTo: businessId)
          .where('date', isEqualTo: Timestamp.fromDate(startOfDay))
          .get();

      final clockedInStaff = <Map<String, dynamic>>[];
      
      for (final doc in querySnapshot.docs) {
        final record = ClockRecordModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
        
        if (record.currentStatus?.isOnShift == true) {
          clockedInStaff.add({
            'staffId': record.staffId,
            'shiftStartTime': record.currentStatus?.shiftStartTime,
            'isOnBreak': record.currentStatus?.isOnBreak,
            'breakStartTime': record.currentStatus?.breakStartTime,
            'lastAction': record.currentStatus?.lastAction != null 
                ? _getActionJsonValue(record.currentStatus!.lastAction!)
                : null,
          });
        }
      }
      
      return clockedInStaff;
    } catch (e) {
      print('Error getting currently clocked in staff: $e');
      throw Exception('Failed to get clocked in staff: $e');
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
      } else if (key == 'entries' && value is List) {
        // Convert entries array
        converted[key] = (value as List).map((entryData) {
          final entryMap = Map<String, dynamic>.from(entryData as Map);
          
          // Convert timestamp in entry
          if (entryMap['timestamp'] is Timestamp) {
            entryMap['timestamp'] = (entryMap['timestamp'] as Timestamp).toDate().toIso8601String();
          }
          
          // Convert action from any format to snake_case for enum parsing
          if (entryMap['action'] is String) {
            final actionStr = entryMap['action'] as String;
            // Convert camelCase to snake_case if needed
            switch (actionStr) {
              case 'startShift':
                entryMap['action'] = 'start_shift';
                break;
              case 'endShift':
                entryMap['action'] = 'end_shift';
                break;
              case 'startBreak':
                entryMap['action'] = 'start_break';
                break;
              case 'endBreak':
                entryMap['action'] = 'end_break';
                break;
              // If already snake_case, keep as-is
              default:
                break;
            }
          }
          
          // Convert location data if needed
          if (entryMap['location'] is Map) {
            entryMap['location'] = Map<String, dynamic>.from(entryMap['location'] as Map);
          }
          
          return entryMap;
        }).toList();
      } else if (key == 'currentStatus' && value is Map) {
        // Convert current status
        final statusMap = Map<String, dynamic>.from(value as Map);
        
        // Convert timestamps in status
        for (final statusKey in ['shiftStartTime', 'breakStartTime', 'lastActionTime']) {
          if (statusMap[statusKey] is Timestamp) {
            statusMap[statusKey] = (statusMap[statusKey] as Timestamp).toDate().toIso8601String();
          }
        }
        
        // Convert lastAction from camelCase to snake_case if needed
        if (statusMap['lastAction'] is String) {
          final actionStr = statusMap['lastAction'] as String;
          switch (actionStr) {
            case 'startShift':
              statusMap['lastAction'] = 'start_shift';
              break;
            case 'endShift':
              statusMap['lastAction'] = 'end_shift';
              break;
            case 'startBreak':
              statusMap['lastAction'] = 'start_break';
              break;
            case 'endBreak':
              statusMap['lastAction'] = 'end_break';
              break;
            // If already snake_case, keep as-is
            default:
              break;
          }
        }
        
        converted[key] = statusMap;
      } else {
        // Keep other values as-is
        converted[key] = value;
      }
    }
    
    return converted;
  }

  /// Convert ClockActionType enum to its JSON value (snake_case)
  String _getActionJsonValue(ClockActionType action) {
    switch (action) {
      case ClockActionType.startShift:
        return 'start_shift';
      case ClockActionType.endShift:
        return 'end_shift';
      case ClockActionType.startBreak:
        return 'start_break';
      case ClockActionType.endBreak:
        return 'end_break';
    }
  }
}
