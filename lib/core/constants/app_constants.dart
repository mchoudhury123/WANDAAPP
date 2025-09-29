class AppConstants {
  // Firebase Collections
  static const String staffCollection = 'staff';
  static const String shiftsCollection = 'shifts';
  static const String publishedRotasCollection = 'published_rotas';
  static const String timeClockCollection = 'timeClock';
  static const String worksitesCollection = 'worksites';
  static const String payrollCollection = 'payroll';
  static const String holidayRequestsCollection = 'holidayRequests';

  // Time Clock Types
  static const String clockInType = 'in';
  static const String clockOutType = 'out';

  // Clock Methods
  static const String mobileMethod = 'mobile';
  static const String webMethod = 'web';
  static const String manualMethod = 'manual';

  // Shift Status
  static const String scheduledStatus = 'scheduled';
  static const String confirmedStatus = 'confirmed';
  static const String completedStatus = 'completed';
  static const String cancelledStatus = 'cancelled';

  // Payroll Status
  static const String pendingStatus = 'pending';
  static const String approvedStatus = 'approved';
  static const String paidStatus = 'paid';

  // Staff Roles
  static const String staffRole = 'staff';
  static const String adminRole = 'admin';

  // Currency
  static const String defaultCurrency = 'QAR';

  // Timezone
  static const String defaultTimezone = 'Asia/Qatar';

  // Geofencing
  static const int defaultGeofenceRadiusMeters = 100;
  static const int clockWindowHours = 2; // ±2 hours from shift start

  // UI Constants
  static const int upcomingShiftsDays = 14;
  static const int maxRetryAttempts = 3;
  static const int cacheTimeoutMinutes = 5;
}
