import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/clock_records_repository.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/models/clock_record_model.dart';

// Repository provider
final clockRecordsRepositoryProvider = Provider<ClockRecordsRepository>((ref) {
  return ClockRecordsRepository();
});

// Today's clock record provider
final todaysClockRecordProvider = FutureProvider<ClockRecordModel?>((ref) async {
  final repository = ref.read(clockRecordsRepositoryProvider);
  final authState = ref.read(authStateProvider);
  
  return authState.when(
    data: (user) async {
      if (user != null) {
        print('🕐 Getting today\'s clock record for staff: ${user.id}');
        final record = await repository.getTodaysClockRecord(user.id);
        print('🕐 Today\'s record: ${record?.currentStatus?.isOnShift == true ? "ON SHIFT" : "OFF SHIFT"}');
        return record;
      }
      return null;
    },
    loading: () => null,
    error: (_, __) => null,
  );
});

// Clock action provider
final clockActionProvider = StateNotifierProvider<ClockActionNotifier, AsyncValue<ClockRecordModel?>>((ref) {
  final repository = ref.read(clockRecordsRepositoryProvider);
  return ClockActionNotifier(repository, ref);
});

class ClockActionNotifier extends StateNotifier<AsyncValue<ClockRecordModel?>> {
  final ClockRecordsRepository _repository;
  final Ref _ref;

  ClockActionNotifier(this._repository, this._ref) : super(const AsyncValue.data(null));

  Future<void> performClockAction(ClockActionType action, {String? notes}) async {
    print('🚀 Starting clock action: ${action.name}');
    state = const AsyncValue.loading();
    
    try {
      final authState = _ref.read(authStateProvider);
      print('🔍 Auth state: ${authState.runtimeType}');
      
      final user = await authState.when(
        data: (user) async {
          print('✅ User data: ${user?.id}');
          return user;
        },
        loading: () {
          print('⏳ Auth loading...');
          return null;
        },
        error: (error, _) {
          print('❌ Auth error: $error');
          return null;
        },
      );
      
      if (user == null) {
        print('❌ No user found');
        throw Exception('User not authenticated');
      }

      // Get business ID (you might need to adjust this based on your user model)
      const businessId = 'eYjLEfzuJCIWZoEdl5od'; // Default business ID
      
      print('🕐 Performing clock action: ${action.name} for staff: ${user.id}');
      print('🏢 Business ID: $businessId');
      print('📝 Notes: $notes');
      
      final record = await _repository.createClockAction(
        staffId: user.id,
        businessId: businessId,
        action: action,
        notes: notes,
      );
      
      print('✅ Clock action completed successfully');
      state = AsyncValue.data(record);
      
      // Refresh today's record
      _ref.refresh(todaysClockRecordProvider);
      
    } catch (error, stackTrace) {
      print('💥 Clock action error: $error');
      print('📋 Stack trace: $stackTrace');
      state = AsyncValue.error(error, stackTrace);
      rethrow;
    }
  }
}

// Currently clocked in staff provider (for dashboard)
final currentlyClockedInStaffProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final repository = ref.read(clockRecordsRepositoryProvider);
  const businessId = 'eYjLEfzuJCIWZoEdl5od'; // Default business ID
  
  try {
    return await repository.getCurrentlyClockedInStaff(businessId);
  } catch (e) {
    print('Error getting clocked in staff: $e');
    return [];
  }
});

// Clock status provider - derived from today's record
final clockStatusProvider = Provider<ClockStatusModel?>((ref) {
  final todaysRecord = ref.watch(todaysClockRecordProvider);
  
  return todaysRecord.when(
    data: (record) => record?.currentStatus,
    loading: () => null,
    error: (_, __) => null,
  );
});
