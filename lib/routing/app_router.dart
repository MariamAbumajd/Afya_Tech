import 'package:go_router/go_router.dart';
import 'route_names.dart';
import '../features/auth/presentation/screens/splash_screen.dart';
import '../features/auth/presentation/screens/role_selection_screen.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/create_account_personal_info_screen.dart';
import '../features/auth/presentation/screens/otp_verification_screen.dart';
import '../features/auth/presentation/screens/complete_your_information_screen.dart';

import '../features/doctor/clinic/presentation/screens/my_clinic_screen.dart';
import '../features/doctor/clinic/presentation/screens/clinic_information_screen.dart';
import '../features/doctor/clinic/presentation/screens/clinic_working_hours_screen.dart';
import '../features/doctor/clinic/presentation/screens/booking_settings_screen.dart';
import '../features/doctor/clinic/presentation/screens/application_submitted_screen.dart';
import '../features/doctor/clinic/presentation/screens/clinic_ready_screen.dart';
import '../features/doctor/home/presentation/screens/home_screen.dart';
import '../features/doctor/appointments/presentation/screens/appointments_screen.dart';
import '../features/doctor/patients/presentation/screens/patients_list_screen.dart';
import '../features/doctor/patients/presentation/screens/patient_profile_screen.dart';
import '../features/doctor/reports/presentation/screens/reports_screen.dart';
import '../features/doctor/profile/presentation/screens/doctor_profile_screen.dart';

final appRouter = GoRouter(
  initialLocation: RouteNames.splash,
  routes: [
    GoRoute(
      path: RouteNames.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: RouteNames.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: RouteNames.roleSelection,
      builder: (context, state) => const RoleSelectionScreen(),
    ),
    GoRoute(
      path: RouteNames.login,
      builder: (context, state) {
        final role = state.extra as String? ?? 'User';
        return LoginScreen(role: role);
      },
    ),
    GoRoute(
      path: RouteNames.createAccount,
      builder: (context, state) => const CreateAccountPersonalInfoScreen(),
    ),
    GoRoute(
      path: RouteNames.otpVerification,
      builder: (context, state) => const OtpVerificationScreen(),
    ),
    GoRoute(
      path: RouteNames.completeInfo,
      builder: (context, state) => const CompleteYourInformationScreen(),
    ),
    GoRoute(
      path: RouteNames.myClinic,
      builder: (context, state) => const MyClinicScreen(),
    ),
    GoRoute(
      path: RouteNames.clinicInfo,
      builder: (context, state) => const ClinicInformationScreen(),
    ),
    GoRoute(
      path: RouteNames.clinicWorkingHours,
      builder: (context, state) => const ClinicWorkingHoursScreen(),
    ),
    GoRoute(
      path: RouteNames.bookingSettings,
      builder: (context, state) => const BookingSettingsScreen(),
    ),
    GoRoute(
      path: RouteNames.applicationSubmitted,
      builder: (context, state) => const ApplicationSubmittedScreen(),
    ),
    GoRoute(
      path: RouteNames.clinicReady,
      builder: (context, state) => const ClinicReadyScreen(),
    ),
    GoRoute(
      path: RouteNames.appointments,
      builder: (context, state) => const AppointmentsScreen(),
    ),
    GoRoute(
      path: RouteNames.patientsList,
      builder: (context, state) => const PatientsListScreen(),
    ),
    GoRoute(
      path: RouteNames.patientProfile,
      builder: (context, state) {
        final patientId = state.extra as String?;
        return PatientProfileScreen(patientId: patientId);
      },
    ),
    GoRoute(
      path: RouteNames.reports,
      builder: (context, state) => const ReportsScreen(),
    ),
    GoRoute(
      path: RouteNames.doctorProfile,
      builder: (context, state) => const DoctorProfileScreen(),
    ),
  ],
);
