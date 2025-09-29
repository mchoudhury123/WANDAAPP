import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/weekly_rotas_repository.dart';
import '../../../data/models/weekly_rota_model.dart';
import '../../../data/repositories/auth_repository.dart';

// Provider for upcoming shifts from weekly rotas
final upcomingPublishedRotasProvider = FutureProvider<List<IndividualShiftModel>>((ref) async {
  print('🚀🚀🚀 PROVIDER: upcomingPublishedRotasProvider called!');
  final authState = ref.watch(authStateProvider);
  final weeklyRotasRepository = ref.watch(weeklyRotasRepositoryProvider);
  
  return authState.when(
    data: (staff) async {
      print('🚀🚀🚀 PROVIDER: Staff data received: ${staff?.id}');
      if (staff == null) {
        print('❌❌❌ PROVIDER: No staff found!');
        return [];
      }
      try {
        print('🚀🚀🚀 PROVIDER: Calling getUpcomingShifts for ${staff.id}');
        final result = await weeklyRotasRepository.getUpcomingShifts(staff.id, limit: 3);
        print('🎯🎯🎯 PROVIDER: Got ${result.length} shifts from repository');
        return result;
      } catch (e) {
        print('❌❌❌ PROVIDER: Error getting shifts for user ${staff.id}: $e');
        return [];
      }
    },
    loading: () async {
      print('⏳⏳⏳ PROVIDER: Auth state is loading');
      return [];
    },
    error: (error, stack) async {
      print('❌❌❌ PROVIDER: Auth state error: $error');
      return [];
    },
  );
});

// Provider for next shift
final nextPublishedRotaProvider = FutureProvider<IndividualShiftModel?>((ref) async {
  final authState = ref.watch(authStateProvider);
  final weeklyRotasRepository = ref.watch(weeklyRotasRepositoryProvider);
  
  return authState.when(
    data: (staff) async {
      if (staff == null) return null;
      try {
        return await weeklyRotasRepository.getNextShift(staff.id);
      } catch (e) {
        // If user has no rotas or permission denied, return null
        print('No next shift found for user ${staff.id}: $e');
        return null;
      }
    },
    loading: () async => null,
    error: (error, stack) async => null,
  );
});

// Provider for monthly shifts - SIMPLIFIED VERSION
final monthlyPublishedRotasProvider = FutureProvider.family<List<IndividualShiftModel>, DateTime>((ref, month) async {
  print('📅🚀 MONTHLY PROVIDER: Called for ${month.month}/${month.year}');
  
  try {
    final authState = ref.read(authStateProvider);
    final weeklyRotasRepository = ref.read(weeklyRotasRepositoryProvider);
    
    print('📅🚀 MONTHLY PROVIDER: Auth state type: ${authState.runtimeType}');
    
    final staff = authState.value;
    print('📅🚀 MONTHLY PROVIDER: Staff: ${staff?.id}');
    
    if (staff == null) {
      print('📅❌ MONTHLY PROVIDER: No staff found');
      return [];
    }
    
    print('📅🚀 MONTHLY PROVIDER: Calling getShiftsForMonth for ${staff.id}');
    final result = await weeklyRotasRepository.getShiftsForMonth(staff.id, month);
    print('📅✅ MONTHLY PROVIDER: Returning ${result.length} shifts');
    
    return result;
  } catch (e, stack) {
    print('📅❌ MONTHLY PROVIDER ERROR: $e');
    print('📅❌ STACK: $stack');
    return [];
  }
});

// Stream provider for real-time updates (simplified for now)
final upcomingPublishedRotasStreamProvider = StreamProvider<List<IndividualShiftModel>>((ref) async* {
  final authState = ref.watch(authStateProvider);
  final weeklyRotasRepository = ref.watch(weeklyRotasRepositoryProvider);
  
  await for (final staff in authState.when(
    data: (staff) => Stream.value(staff),
    loading: () => Stream.value(null),
    error: (error, stack) => Stream.value(null),
  )) {
    if (staff == null) {
      yield [];
      continue;
    }
    
    try {
      // For now, just fetch the data periodically (you can enhance with real streams later)
      final shifts = await weeklyRotasRepository.getUpcomingShifts(staff.id, limit: 3);
      yield shifts;
    } catch (e) {
      print('Error streaming shifts for user ${staff.id}: $e');
      yield [];
    }
  }
});
