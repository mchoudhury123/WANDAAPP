import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/shifts_repository.dart';
import '../../../data/models/shift_model.dart';
import '../../../data/repositories/auth_repository.dart';

// Provider for upcoming shifts
final upcomingShiftsProvider = FutureProvider<List<ShiftModel>>((ref) async {
  final authState = ref.watch(authStateProvider);
  final shiftsRepository = ref.watch(shiftsRepositoryProvider);
  
  return authState.when(
    data: (staff) async {
      if (staff == null) return [];
      try {
        return await shiftsRepository.getUpcomingShifts(staff.id);
      } catch (e) {
        // If user has no shifts or permission denied, return empty list
        print('No shifts found for user ${staff.id}: $e');
        return [];
      }
    },
    loading: () async => [],
    error: (error, stack) async => [],
  );
});

// Provider for next shift
final nextShiftProvider = FutureProvider<ShiftModel?>((ref) async {
  final authState = ref.watch(authStateProvider);
  final shiftsRepository = ref.watch(shiftsRepositoryProvider);
  
  return authState.when(
    data: (staff) async {
      if (staff == null) return null;
      try {
        return await shiftsRepository.getNextShift(staff.id);
      } catch (e) {
        // If user has no shifts or permission denied, return null
        print('No next shift found for user ${staff.id}: $e');
        return null;
      }
    },
    loading: () async => null,
    error: (error, stack) async => null,
  );
});

// Provider for shifts by date range
final shiftsByDateRangeProvider = FutureProvider.family<List<ShiftModel>, DateRange>((ref, dateRange) async {
  final authState = ref.watch(authStateProvider);
  final shiftsRepository = ref.watch(shiftsRepositoryProvider);
  
  return authState.when(
    data: (staff) async {
      if (staff == null) return [];
      return await shiftsRepository.getShiftsByDateRange(
        staff.id,
        dateRange.start,
        dateRange.end,
      );
    },
    loading: () async => [],
    error: (error, stack) async => [],
  );
});

// Date range class for the provider
class DateRange {
  final DateTime start;
  final DateTime end;
  
  const DateRange({
    required this.start,
    required this.end,
  });
}
