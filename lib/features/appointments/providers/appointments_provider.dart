import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/appointments_repository.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/models/appointment_model.dart';

// Repository provider
final appointmentsRepositoryProvider = Provider<AppointmentsRepository>((ref) {
  return AppointmentsRepository();
});

// Today's appointments provider
final todaysAppointmentsProvider = FutureProvider<List<AppointmentModel>>((ref) async {
  print('🚀🚀🚀 PROVIDER: todaysAppointmentsProvider called!');
  
  final authState = ref.watch(authStateProvider);
  final appointmentsRepository = ref.watch(appointmentsRepositoryProvider);

  return authState.when(
    data: (user) {
      if (user == null) {
        print('❌❌❌ PROVIDER: No authenticated user');
        return <AppointmentModel>[];
      }
      
      print('🚀🚀🚀 PROVIDER: User data received: ${user.id}');
      print('🚀🚀🚀 PROVIDER: Calling getTodaysAppointments for ${user.id}');
      
      return appointmentsRepository.getTodaysAppointments(
        user.id,
        // Note: businessId filtering removed as StaffModel doesn't have businessId field
      );
    },
    loading: () {
      print('⏳⏳⏳ PROVIDER: Auth state loading');
      return <AppointmentModel>[];
    },
    error: (error, stack) {
      print('❌❌❌ PROVIDER: Auth error: $error');
      return <AppointmentModel>[];
    },
  );
});

// This week's appointments provider
final thisWeekAppointmentsProvider = FutureProvider<List<AppointmentModel>>((ref) async {
  print('📅📅📅 PROVIDER: thisWeekAppointmentsProvider called!');
  
  final authState = ref.watch(authStateProvider);
  final appointmentsRepository = ref.watch(appointmentsRepositoryProvider);

  return authState.when(
    data: (user) {
      if (user == null) {
        print('❌❌❌ PROVIDER: No authenticated user');
        return <AppointmentModel>[];
      }
      
      print('📅📅📅 PROVIDER: User data received: ${user.id}');
      print('📅📅📅 PROVIDER: Calling getThisWeekAppointments for ${user.id}');
      
      return appointmentsRepository.getThisWeekAppointments(
        user.id,
        // Note: businessId filtering removed as StaffModel doesn't have businessId field
      );
    },
    loading: () {
      print('⏳⏳⏳ PROVIDER: Auth state loading');
      return <AppointmentModel>[];
    },
    error: (error, stack) {
      print('❌❌❌ PROVIDER: Auth error: $error');
      return <AppointmentModel>[];
    },
  );
});

// All appointments provider
final allAppointmentsProvider = FutureProvider<List<AppointmentModel>>((ref) async {
  print('📋📋📋 PROVIDER: allAppointmentsProvider called!');
  
  final authState = ref.watch(authStateProvider);
  final appointmentsRepository = ref.watch(appointmentsRepositoryProvider);

  return authState.when(
    data: (user) {
      if (user == null) {
        print('❌❌❌ PROVIDER: No authenticated user');
        return <AppointmentModel>[];
      }
      
      print('📋📋📋 PROVIDER: User data received: ${user.id}');
      print('📋📋📋 PROVIDER: Calling getAllAppointments for ${user.id}');
      
      return appointmentsRepository.getAllAppointments(
        user.id,
        // Note: businessId filtering removed as StaffModel doesn't have businessId field
      );
    },
    loading: () {
      print('⏳⏳⏳ PROVIDER: Auth state loading');
      return <AppointmentModel>[];
    },
    error: (error, stack) {
      print('❌❌❌ PROVIDER: Auth error: $error');
      return <AppointmentModel>[];
    },
  );
});

// Appointment statistics provider
final appointmentStatsProvider = FutureProvider<Map<String, int>>((ref) async {
  print('📊📊📊 PROVIDER: appointmentStatsProvider called!');
  
  final authState = ref.watch(authStateProvider);
  final appointmentsRepository = ref.watch(appointmentsRepositoryProvider);

  return authState.when(
    data: (user) async {
      if (user == null) {
        print('❌❌❌ PROVIDER: No authenticated user');
        return <String, int>{};
      }
      
      print('📊📊📊 PROVIDER: User data received: ${user.id}');
      print('📊📊📊 PROVIDER: Calling getAppointmentStats for ${user.id}');
      
      return appointmentsRepository.getAppointmentStats(
        user.id,
        // Note: businessId filtering removed as StaffModel doesn't have businessId field
      );
    },
    loading: () async {
      print('⏳⏳⏳ PROVIDER: Auth state loading');
      return <String, int>{};
    },
    error: (error, stack) async {
      print('❌❌❌ PROVIDER: Auth error: $error');
      return <String, int>{};
    },
  );
});

// Revenue provider
final revenueProvider = FutureProvider<double>((ref) async {
  print('💰💰💰 PROVIDER: revenueProvider called!');
  
  final authState = ref.watch(authStateProvider);
  final appointmentsRepository = ref.watch(appointmentsRepositoryProvider);

  return authState.when(
    data: (user) async {
      if (user == null) {
        print('❌❌❌ PROVIDER: No authenticated user');
        return 0.0;
      }
      
      print('💰💰💰 PROVIDER: User data received: ${user.id}');
      print('💰💰💰 PROVIDER: Calling calculateRevenue for ${user.id}');
      
      return appointmentsRepository.calculateRevenue(
        user.id,
        // Note: businessId filtering removed as StaffModel doesn't have businessId field
      );
    },
    loading: () async {
      print('⏳⏳⏳ PROVIDER: Auth state loading');
      return 0.0;
    },
    error: (error, stack) async {
      print('❌❌❌ PROVIDER: Auth error: $error');
      return 0.0;
    },
  );
});
