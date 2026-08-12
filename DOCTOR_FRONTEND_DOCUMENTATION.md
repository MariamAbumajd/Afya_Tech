# Doctor Frontend Documentation

## 1. Overview
The Doctor frontend of the Afya Tech application serves as the primary interface for doctors to manage their clinic setup, appointments, patient records, and daily operations. This documentation provides a comprehensive map of the existing frontend architecture for the Backend Developer to easily integrate the upcoming backend services.

- **Implemented Frontend**: The UI, navigation routing (`go_router`), local state architectures (`ChangeNotifier`), and form validations have all been completely implemented.
- **Development/Sample Data**: The current application uses in-memory mock data (e.g. `ProfileState`, `AppointmentsState`) to simulate network responses and render the UI. 
- **Backend Integration Required**: Real API integrations, token-based authentication, and data persistence layers must be implemented to replace the mock states.
- **Known Limitations**: The state is ephemeral and resides strictly in memory. Navigating through the app will preserve state, but completely reloading the application will reset all modifications to their mock defaults.

## 2. Doctor Screens

### Authentication & Registration Flow
* **Splash Screen** 
  * **Route**: `/splash`
  * **File path**: `lib/features/auth/presentation/screens/splash_screen.dart`
  * **Purpose**: Initial app loading screen.
  * **Previous screen**: None
  * **Next screen**: Role Selection
  * **Main user actions**: Wait for initialization.

* **Role Selection**
  * **Route**: `/role_selection`
  * **File path**: `lib/features/auth/presentation/screens/role_selection_screen.dart`
  * **Purpose**: Select user type (Doctor/Receptionist).
  * **Previous screen**: Splash Screen
  * **Next screen**: Login
  * **Main user actions**: Choose "Doctor" role.

* **Login**
  * **Route**: `/login`
  * **File path**: `lib/features/auth/presentation/screens/login_screen.dart`
  * **Purpose**: Authenticate existing users.
  * **Previous screen**: Role Selection
  * **Next screen**: Clinic Ready (or Home, if approved)
  * **Main user actions**: Enter email/phone, password, press Login.

* **Create Account**
  * **Route**: `/create_account`
  * **File path**: `lib/features/auth/presentation/screens/create_account_personal_info_screen.dart`
  * **Purpose**: First step of registration (Personal Info).
  * **Previous screen**: Login
  * **Next screen**: OTP Verification
  * **Main user actions**: Enter name, email, password.

* **OTP Verification**
  * **Route**: `/otp_verification`
  * **File path**: `lib/features/auth/presentation/screens/otp_verification_screen.dart`
  * **Purpose**: Verify email/phone via code.
  * **Previous screen**: Create Account
  * **Next screen**: Complete Info
  * **Main user actions**: Enter OTP code, submit.

* **Complete Information**
  * **Route**: `/complete_info`
  * **File path**: `lib/features/auth/presentation/screens/complete_your_information_screen.dart`
  * **Purpose**: Finalize doctor identity details.
  * **Previous screen**: OTP Verification
  * **Next screen**: My Clinic (Setup)
  * **Main user actions**: Upload ID, fill specialty.

### Clinic Setup Flow
* **My Clinic**
  * **Route**: `/my_clinic`
  * **File path**: `lib/features/doctor/clinic/presentation/screens/my_clinic_screen.dart`
  * **Purpose**: Start clinic configuration.
  * **Previous screen**: Complete Information
  * **Next screen**: Clinic Info
  * **Main user actions**: Proceed to clinic setup.

* **Clinic Information**
  * **Route**: `/clinic_info`
  * **File path**: `lib/features/doctor/clinic/presentation/screens/clinic_information_screen.dart`
  * **Purpose**: Enter clinic location, contact, and fee.
  * **Previous screen**: My Clinic
  * **Next screen**: Clinic Working Hours
  * **Main user actions**: Fill address, phone, fee, save.

* **Clinic Working Hours**
  * **Route**: `/clinic_working_hours`
  * **File path**: `lib/features/doctor/clinic/presentation/screens/clinic_working_hours_screen.dart`
  * **Purpose**: Configure weekly availability.
  * **Previous screen**: Clinic Information (or Doctor Profile if editing)
  * **Next screen**: Booking Settings
  * **Main user actions**: Add/remove sessions, select times.

* **Booking Settings**
  * **Route**: `/booking_settings`
  * **File path**: `lib/features/doctor/clinic/presentation/screens/booking_settings_screen.dart`
  * **Purpose**: Configure appointment rules.
  * **Previous screen**: Clinic Working Hours
  * **Next screen**: Application Submitted
  * **Main user actions**: Set slot duration, accept terms.

* **Application Submitted**
  * **Route**: `/application_submitted`
  * **File path**: `lib/features/doctor/clinic/presentation/screens/application_submitted_screen.dart`
  * **Purpose**: Waiting for admin approval.
  * **Previous screen**: Booking Settings
  * **Next screen**: Clinic Ready
  * **Main user actions**: Return to login/wait.

* **Clinic Ready**
  * **Route**: `/clinic_ready`
  * **File path**: `lib/features/doctor/clinic/presentation/screens/clinic_ready_screen.dart`
  * **Purpose**: Success state for verified clinic.
  * **Previous screen**: Application Submitted (or Login)
  * **Next screen**: Home
  * **Main user actions**: Go to Dashboard.

### Main Authenticated Flow (Dashboard)
* **Home (Dashboard)**
  * **Route**: `/`
  * **File path**: `lib/features/doctor/home/presentation/screens/home_screen.dart`
  * **Purpose**: Main overview, current queue, quick stats.
  * **Previous screen**: Clinic Ready (or any bottom nav)
  * **Next screen**: Any bottom nav route
  * **Main user actions**: View current patient, navigate tabs.

* **Appointments**
  * **Route**: `/appointments`
  * **File path**: `lib/features/doctor/appointments/presentation/screens/appointments_screen.dart`
  * **Purpose**: View Today/Tomorrow/Week queues.
  * **Previous screen**: Home
  * **Next screen**: Patient Profile (on tap)
  * **Main user actions**: Start consultation, view queue.

* **Patients List**
  * **Route**: `/patients_list`
  * **File path**: `lib/features/doctor/patients/presentation/screens/patients_list_screen.dart`
  * **Purpose**: Searchable patient database.
  * **Previous screen**: Home
  * **Next screen**: Patient Profile
  * **Main user actions**: Search patients, view records.

* **Patient Profile**
  * **Route**: `/patient_profile`
  * **File path**: `lib/features/doctor/patients/presentation/screens/patient_profile_screen.dart`
  * **Purpose**: View medical history and details of a specific patient.
  * **Previous screen**: Patients List / Appointments
  * **Next screen**: None
  * **Main user actions**: View history, finish consultation.

* **Reports**
  * **Route**: `/reports`
  * **File path**: `lib/features/doctor/reports/presentation/screens/reports_screen.dart`
  * **Purpose**: View analytics (Revenue, Patients, Appointments).
  * **Previous screen**: Home
  * **Next screen**: None
  * **Main user actions**: Toggle report tabs, view dynamic charts.

* **Doctor Profile**
  * **Route**: `/doctor_profile`
  * **File path**: `lib/features/doctor/profile/presentation/screens/doctor_profile_screen.dart`
  * **Purpose**: Manage clinic details, working hours, and settings.
  * **Previous screen**: Home
  * **Next screen**: Clinic Working Hours / Login (Logout)
  * **Main user actions**: Edit clinic info, edit hours, toggle payments, log out.

## 3. Doctor Navigation Flow

```mermaid
graph TD
    Splash[/splash/] --> RoleSelection[/role_selection/]
    RoleSelection --> Login[/login/]
    
    Login --> CreateAcc[/create_account/]
    CreateAcc --> OTP[/otp_verification/]
    OTP --> CompleteInfo[/complete_info/]
    CompleteInfo --> MyClinic[/my_clinic/]
    MyClinic --> ClinicInfo[/clinic_info/]
    ClinicInfo --> ClinicWH[/clinic_working_hours/]
    ClinicWH --> BookingSet[/booking_settings/]
    BookingSet --> AppSub[/application_submitted/]
    AppSub --> ClinicReady[/clinic_ready/]
    
    Login -.->|If Approved| ClinicReady
    
    ClinicReady --> Home[/home/]
    
    Home <--> Appointments[/appointments/]
    Home <--> Patients[/patients_list/]
    Home <--> Reports[/reports/]
    Home <--> Profile[/doctor_profile/]
    
    Appointments --> PatientProfile[/patient_profile/]
    Patients --> PatientProfile
    
    Profile -->|Edit Hours| ClinicWH
    Profile -->|Logout| Login
```

## 4. Project Architecture

The frontend follows a highly modular, feature-based architecture utilizing native Flutter constructs.

- **UI/screens**: Located within `lib/features/<feature>/presentation/screens/`. Implemented using `StatefulWidget` and `StatelessWidget`.
- **Models**: Native Dart classes (e.g., `DoctorProfile`, `Patient`, `WorkingDay`). Many are currently defined directly alongside their state files in `lib/core/state/`.
- **State management**: Vanilla `ChangeNotifier` singleton classes (e.g., `ProfileState`, `AppointmentsState`, `WorkingHoursState`) located inside `lib/core/state/`. There is no third-party state package (like Bloc, Provider, or Riverpod) installed for this logic; UI components react using `setState()` in combination with `.addListener()`.
- **Controllers/BLoC/Cubit/Provider/etc.**: None used. The project relies on standard `ChangeNotifier` patterns.
- **Repositories**: Needs verification. Currently, no actual repository layer exists. The API calls and data layers need to be built by the backend developer.
- **Services**: Needs verification. No concrete API services exist yet. State classes currently simulate network delays internally.
- **Navigation**: Managed via `go_router`. Centralized inside `lib/routing/app_router.dart` and strictly using static strings from `route_names.dart`.
- **Shared widgets**: High-reusability components located in `lib/core/widgets/` (e.g., `AppButton`, `AppTextField`, `AppBottomNavBar`).

## 5. Important Files

| File | Responsibility |
|------|----------------|
| `lib/routing/app_router.dart` | Configures the `go_router` instance and all screen mappings. |
| `lib/routing/route_names.dart` | Centralizes all static string constants for route paths. |
| `lib/core/widgets/app_bottom_nav_bar.dart` | The reusable bottom navigation shell used across the dashboard. |
| `lib/core/state/profile_state.dart` | Shared state holding the authenticated Doctor's profile and Clinic information. |
| `lib/core/state/appointments_state.dart` | Shared state managing the queues (Waiting, In Consultation, Completed). |
| `lib/core/state/patients_state.dart` | Shared state storing the global patient list and histories. |
| `lib/core/state/reports_state.dart` | Shared state delivering analytical data and chart metrics for the Reports screen. |
| `lib/core/state/working_hours_state.dart` | Shared state managing the editable clinic schedule between setup and profile screens. |

## 6. Current Frontend vs Backend

| Feature | Current Frontend | Backend Required |
|---------|------------------|------------------|
| Authentication & Login | UI validation passes; mocks `context.go()` | Real JWT/Session API to verify credentials. |
| Registration / Onboarding | Fully interactive multi-step forms | Endpoints to submit and store doctor & clinic application data. |
| Dashboard Stats | Hardcoded/Mock UI properties | API to retrieve current-day metrics (queue size, pending). |
| Appointment Management | `AppointmentsState` manages memory queue | API to sync status changes (Start Consult, Finish). |
| Patients Database | `PatientsState` filters local mock arrays | Search/Fetch API for retrieving paginated real records. |
| Reports & Charts | `ReportsState` provides mock dynamic data | Backend aggregation endpoints to serve true historical metrics. |
| Profile / Clinic Editing | Edits validate locally and instantly mutate state | `PUT/PATCH` endpoints to save modified Clinic/Working hours. |

## 7. Doctor Registration & Setup Logic

### Registration Flow Screens

* **Create Account**
  * **Purpose**: Collect initial doctor identity credentials.
  * **Inputs**: First Name, Last Name, Email/Phone, Password.
  * **State**: Local UI controllers.
  * **Validation**: Required fields, length constraints, email/phone format.
  * **Navigation**: Proceeds to OTP Verification.
  * **Data produced**: User credentials.
  * **Backend data required**: Endpoint to register user and generate OTP.

* **OTP Verification**
  * **Purpose**: Verify contact information.
  * **Inputs**: 4-digit code.
  * **State**: Local UI state.
  * **Validation**: Ensures code is complete.
  * **Navigation**: Proceeds to Complete Information.
  * **Data produced**: Verification token/status.
  * **Backend data required**: Endpoint to validate OTP.

* **Complete Information**
  * **Purpose**: Collect professional details.
  * **Inputs**: Job Title, Specialty, About Doctor, Gender, Profile Image/ID.
  * **State**: Local UI state.
  * **Validation**: All dropdowns and text fields are required.
  * **Navigation**: Proceeds to My Clinic (intro).
  * **Data produced**: Professional profile data.
  * **Backend data required**: Endpoint to save profile details.

* **Clinic Information**
  * **Purpose**: Define the physical clinic.
  * **Inputs**: Clinic Name, Address, Phone, Consultation Fee.
  * **State**: Local UI state (or ProfileState when editing).
  * **Validation**: Required fields, numeric fee > 0.
  * **Navigation**: Proceeds to Clinic Working Hours.
  * **Data produced**: Clinic location and pricing.
  * **Backend data required**: Endpoint to save clinic details.

* **Clinic Working Hours**
  * **Purpose**: Define weekly availability.
  * **Inputs**: Active days, Start/End times per session.
  * **State**: Pushes to WorkingHoursState.
  * **Validation**: At least one day, End > Start, no overlaps.
  * **Navigation**: Proceeds to Booking Settings.
  * **Data produced**: Standardized schedule array.
  * **Backend data required**: Endpoint to save clinic schedules.

* **Booking Settings**
  * **Purpose**: Define appointment and queue parameters.
  * **Inputs**: Consultation Duration, Payment Methods, Virtual/Priority Queue toggles.
  * **State**: Local UI state.
  * **Validation**: Valid duration, at least one payment method.
  * **Navigation**: Proceeds to Application Submitted.
  * **Data produced**: Configuration flags and durations.
  * **Backend data required**: Endpoint to save final booking configuration and finalize application submission.

### Account Status Concept
The frontend differentiates doctor flow based on application approval status:
- **Pending (Application Submitted)**: The ApplicationSubmittedScreen displays a visual timeline (Application Received, Document Review, Account Verification) indicating the account is locked pending manual review. It routes the user back to Login.
- **Approved (Clinic Ready)**: The ClinicReadyScreen is a success state indicating approval, allowing the doctor to proceed into the authenticated Home dashboard.
- *Backend Note*: The frontend currently mocks this flow linearly. The Backend must eventually supply an "Account Status" flag upon login so the frontend router can intelligently direct the doctor to the Dashboard, the Pending screen, or back into the Setup flow if incomplete.

## 8. Working Hours Logic
The Clinic Working Hours screen enforces strict, real-world scheduling rules:
- **Available days**: Saturday through Friday (7 days).
- **Active/inactive days**: Managed via an isEnabled boolean property. Days can be toggled via a checkbox/switch.
- **Sessions**: Each active day holds a List<WorkingSession>.
- **Start time & End time**: Managed using TimeOfDay, converted to total minutes from midnight for mathematical validation.
- **Multiple sessions**: A day can have up to 2 distinct sessions (e.g., Morning and Evening).
- **Add session**: A "+ Add an Evening Session" button appears only if sessions.length < 2.
- **Delete session**: Individual sessions can be deleted. If the very last session is deleted, the day automatically becomes inactive (isEnabled = false).
- **Time picker**: Utilizes the native Flutter showTimePicker dialog.
- **End time validation**: Strictly validates that a session's End Time is mathematically greater than its Start Time.
- **Overlap validation**: Iterates through sessions on the same day to ensure time ranges do not cross or overlap.
- **Save behavior**: Verifies global validity (at least one active day), triggers a loading state, and successfully updates the shared data layer.
- **Shared state & Profile synchronization**: Edits are dispatched to the singleton WorkingHoursState. The ProfileState actively listens to this state and dynamically unpacks the WorkingDay models into string representations (e.g., "10:00 AM - 4:00 PM") for the Profile UI, guaranteeing zero data duplication.

## 9. Booking Settings

### Consultation Duration
The frontend strictly limits slot durations to the following exact string values in the code:
5 min, 10 min, 15 min, 20 min, 25 min, 30 min, 35 min, 40 min, 45 min, 50 min, 55 min, 60 min, 75 min, 90 min, 105 min, 120 min.

### Payment Methods
- **Options**: Cash and Electronic Payment.
- **Validation**: The form validator enforces that at least one of these two boolean flags is 	rue.

### Queue Settings
- **Virtual Queue**: Boolean switch allowing patients to track their position.
- **Priority Queue**: Boolean switch for priority patients with an additional fee.
- **Behavior**: Handled strictly as local UI toggles in the frontend. The backend will need to ingest these booleans to enforce the actual logical queuing and billing algorithms.

## 10. Validation Summary

| Screen | Field | Validation | User Feedback | Backend Relevance |
|--------|-------|------------|---------------|-------------------|
| Create Account | First Name | Required, min 2 chars | "First name is required" / "Too short" | Validate DB limits |
| Create Account | Last Name | Required, min 2 chars | "Last name is required" / "Too short" | Validate DB limits |
| Create Account | Email/Phone | Required, valid format | "Please enter email or phone" | Unique constraint, auth |
| Create Account | Password | Required, min 8 chars | "Password is required" / "Too short" | Secure hashing |
| Complete Info | Job Title | Not null | "Please select your job title." | Store attribute |
| Complete Info | Specialty | Not null | "Please select your specialty." | Store attribute |
| Complete Info | Gender | Not null | "Please select your gender." | Store attribute |
| Clinic Info | Clinic Name | Not empty | "Cannot be empty" | Store attribute |
| Clinic Info | Address | Not empty | "Cannot be empty" | Store attribute |
| Clinic Info | Phone | Not empty, valid | "Cannot be empty" / "Invalid phone" | Store contact |
| Clinic Info | Fee | Not empty, > 0 | "Cannot be empty" / "Invalid fee amount" | Store pricing |
| Working Hours | Schedule | > 0 active days | "Please select at least one working day." | Reject empty schedules |
| Working Hours | Sessions | End > Start, no overlaps | "End time must be later..." / "Working hours cannot overlap." | Store sanitized times |
| Booking Settings | Duration | Contained in allowed list | "Please select a consultation duration." | Generate calendar slots |
| Booking Settings | Payment | At least 1 method | "Please select at least one payment method." | Enable transaction types |

## 11. Backend Integration Notes

To successfully power the Registration and Setup flow, the Backend will eventually need to provide APIs that can receive and store:
- **Doctor Profile Data**: First Name, Last Name, Email/Phone, Password, Job Title, Specialty, Bio, Gender, Profile Image URL.
- **Clinic Data**: Clinic Name, Address, Phone, Consultation Fee.
- **Clinic Working Hours**: An array mapping 7 days to boolean active states, containing an array of session objects (start/end times).
- **Booking Preferences**: Consultation Duration (integer/string), Cash Enabled (bool), Electronic Enabled (bool), Virtual Queue Enabled (bool), Priority Queue Enabled (bool).
- **Account Status**: An enumeration or flag (e.g., PENDING, APPROVED, REJECTED, INCOMPLETE) passed during Login/Session retrieval to properly branch the router logic.


## 12. Doctor Dashboard & Appointments

### Home Dashboard
The Home Screen (/home) serves as the central command center for the doctor's daily operations.
- **Doctor information**: Displayed at the top header (currently mocked as Dr. Ahmed Ali, Nasr City).
- **Clinic information**: Used alongside the doctor profile in the header.
- **Today's appointments**: A stat card calculates this by filtering the shared _appointmentsState array where the date matches today.
- **Waiting count**: Computed dynamically via _appointments.where((a) => a.status == 'Waiting').length.
- **Completed visits**: Computed dynamically via _appointments.where((a) => a.status == 'Completed').length.
- **In Consultation**: Computed dynamically via _appointments.where((a) => a.status == 'In Consultation').length.
- **Revenue**: *Not displayed on the Home Dashboard.* (It is architected into the separate Reports screen).
- **Appointment cards**: A scrollable vertical list of today's appointments, rendered via a reusable card widget.
- **Quick actions**: Context-aware CTAs on the cards (e.g., Start Consultation, Complete Consultation).
- **Empty state**: If no appointments exist, an EmptyState component with an icon is shown.
- **Loading state**: Simulated during initialization using a DashboardStateStatus.loading enum.
- **Error state**: Handled via 	ry-catch; updates UI to DashboardStateStatus.error.
- **Refresh behavior**: Triggered manually to re-fetch data using _loadDashboardData(isRefresh: true).
- **Bottom navigation**: Controlled through a reusable _bottomNav function mapping static routes.

### Appointment Status Lifecycle
The frontend implements a strict, unidirectional 3-state lifecycle for appointments:
- **Waiting**
  - **Meaning**: Patient is in the queue, awaiting their turn.
  - **UI behavior**: Colored Orange. Button CTA: Start Consultation.
  - **Available action**: Tapping the CTA updates the state.
  - **Next possible state**: In Consultation.
- **In Consultation**
  - **Meaning**: Patient is currently inside the clinic room with the doctor.
  - **UI behavior**: Colored Blue. Button CTA: Complete Consultation.
  - **Available action**: Tapping the CTA updates the state.
  - **Next possible state**: Completed.
- **Completed**
  - **Meaning**: The visit is permanently finished.
  - **UI behavior**: Colored Green. Button CTA: Completed (disabled).
  - **Available action**: None.
  - **Next possible state**: Terminal state.

*(Note: Transitions like "Continue Consultation" do not exist in the implemented code. The flow strictly moves from Waiting -> In Consultation -> Completed).*

### Appointment Screens
The requirements mentioned 13_appointments_today, 14_appointments_tomorrow, and 15_appointments_week.
**Verification**: These are **NOT** individual screens or routes. They are implemented as three unified tabs within a single screen.
- **Route**: /appointments
- **File**: lib/features/doctor/appointments/presentation/screens/appointments_screen.dart

**Features Details:**
- **Segmented control**: Uses a native Flutter TabBar nested inside a styled Container.
- **Selected state**: The active tab receives a white pill indicator background, and the text turns deep teal.
- **Search**: A TextField at the top triggers the _onSearchChanged method.
- **Filtering**: Locally filters the active tab's array based on patientName or queueNumber (case-insensitive).
- **Appointment list**: Rendered using ListView.separated wrapped in a RefreshIndicator.
- **Queue number**: Extracted from the model and rendered in a teal badge (e.g.,  1).
- **Appointment status**: Displays dynamic background/text colors mapped to the string value (Waiting, In Consultation, Completed).
- **Payment status**: Rendered on the card adjacent to the appointment status.
- **Empty state**: Reuses the EmptyState component. The message dynamically switches to "No appointments found" if a search query is active.
- **Loading state**: Integrates the Shimmer package to display animated skeleton loading cards while isLoading is true.
- **Error state**: Displays an error text with a "Try Again" button mapped to efreshAppointments().
- **Navigation**: Integrated tightly into the AppBottomNavBar.

### Payment Status
- **Paid**: The patient has successfully settled the appointment fee.
- **Unpaid**: The fee is pending settlement.
**Difference between Appointment Status & Payment Status**:
Appointment Status tracks clinical presence (Waiting, Consultation, Completed). Payment Status purely tracks financial settlement. A patient can mathematically be 'Completed' but still 'Unpaid', or 'Waiting' and 'Paid'. The frontend treats them as two completely decoupled data strings.

### Search Logic
- **Target Fields**: The search iterates through the appointments and checks if the query is a substring of patientName OR queueNumber.
- **Debounce**: **Yes, it is implemented.** The TextField listener implements a 500ms Timer debounce. This successfully prevents rapid keystrokes from flooding the UI thread or backend with immediate search filters until the user stops typing for half a second.

### Dashboard Data Requirements

| Data | Frontend Usage | Backend Requirement |
|------|----------------|---------------------|
| Doctor | Dashboard Header (Name, Clinic) | GET profile endpoint returning basic metadata. |
| Appointments | Lists patients, times, and queues in Tabs | GET endpoint returning array of Appointment models. |
| Queue | Calculates mathematical counts for stat cards | Fast-aggregate endpoint for daily queue sizes. |
| Revenue | Analytics on the Reports Screen | Aggregate endpoint summing payments. |
| Status | Drives card UI colors and CTAs | Enum string mapping precisely to UI states. |
| Payment status | Drives secondary badge | String field indicating Paid/Unpaid. |

### Sample/Development Data
Currently, all dashboard and appointment logic relies on _initSampleData() inside ppointments_state.dart.
This includes:
- Hardcoded Doctor Profile (Dr. Ahmed Ali).
- 7 mock appointments manually assigned to Today, Tomorrow, and Next Week.
- Hardcoded IDs, patient names, times, and statuses.

**Backend Replacement**: This mock generator must be replaced by a real REST API GET request. The frontend expects an array of JSON objects matching the properties defined in AppointmentModel, scoped to the authenticated doctor's ID and filtered by the requested date bounds.


## 13. Patients & Reports

### Patients List
- **Screens**: 19_patients_list (Route: /patients_list, File: patients_list_screen.dart)
- **Search**: A native TextField maps keystrokes to a _searchQuery state variable.
- **Filtering**: Implemented with a 500ms Timer debounce. Matches query against patient Name or ID (case-insensitive).
- **Patient cards**: Renders a vertical scrollable list of _PatientListItem widgets.
- **Displayed Data**: Patient Initials, Name (e.g. Mona Ali), Age & Gender (e.g. 24 Year • Female), Phone, Visit count (5 Visits), and Last visit (3 Days ago).
- **Loading**: Implements a native list of 4 skeleton Shimmer containers imitating the card shape.
- **Empty state**: Reactively switches text (e.g., "No patients match your search." vs "No patients found.").
- **Error state**: Catches initialization failures and shows a "Try Again" button linked to efreshPatients().

### Patient Profile
- **Screens**: 20_patient_profile (Route: /patient_profile, File: patient_profile_screen.dart)
- **Data passed**: Passed explicitly as a String via extra: id in the go_router push method. The Profile screen receives patientId as a property and fetches the model via _patientsState.getPatientById(widget.patientId).
- **Patient information**: Shows Initials in a colored circle, alongside Name, Age, Gender, and Phone.
- **Medical Meta**: Allergy, Blood type, and Visit count are displayed in stylized InfoTile components.
- **Start Consultation**: The screen scans _appointmentsState to check if the patient has an appointment *today*. If yes, it dynamically shows context-aware CTAs (e.g., "Start Consultation"). If not, it falls back to a disabled "No Appointment Today" UI block.
- **Navigation**: Uses a top-bar chevron to context.go() back to the list. Incorporates the standard dashboard bottom navigation.

### Reports
- **Screens**: 16_reports_revenue, 17_reports_patients, and 18_reports_appointments are actually implemented as 3 distinct Tabs within a single unified route (/reports, File: eports_screen.dart).
- **Tab/segment state**: Uses TabBar and TabBarView governed by a DefaultTabController.
- **Statistic cards**: Rendered via a reusable _reportCard() that standardizes titles, subtitles, units, icons, and dynamic colored pill badges (e.g., "+15%").
- **Data displayed**:
  - Revenue: Today's Revenue, Week's Revenue, Month's Revenue, Avg/Patient.
  - Patients: Today's Patients, Week's Patients, Total Patients, New Patients.
  - Appointments: Today's Appointments, Completed, Waiting, In Consultation.
- **Chart type**: Utilizes the l_chart package for the Bar Charts (Revenue & Patients) and a custom fractional-width widget stack for Appointment Distribution.
- **Chart data**: Direct mathematical projection of the numerical lists held in ReportsState.
- **Loading**: Dedicated Shimmer structure replicating the 2-column grid of stat cards and the chart container below them.
- **Empty state**: Validates if the specific tab's model is null before rendering an empty message.
- **Error state**: Shows standard error text with a "Try Again" refresh hook.

### Dynamic Charts
All charts derive their visual dimensions dynamically from the numerical arrays. Fixed visual heights are strictly avoided.
- **fl_chart integrations**: The library automatically extrapolates the Y-axis maxY boundaries relative to the maximum numerical value passed in the BarChartGroupData.
- **Appointment Reports (Distribution by Status)**: 
  - Tracks 3 variables: **Completed**, **Waiting**, and **In Consultation**.
  - **Dynamic Scaling**: A builder loops through the integer counts to identify the highest value (maxCount). Every bar's width is then calculated as a mathematical fraction (count / maxDivisor). 
  - When backend endpoints supply entirely different numerical values, the layout will gracefully and proportionally adapt automatically, assigning the longest visual bar to the highest mathematical value.
*(Note: Real-time telemetry/websockets are NOT implemented; the charts only update on component mount or manual pull-to-refresh).*

### Backend Data Requirements

| Target Data | Frontend Needs | Backend API Requirement |
|-------------|----------------|-------------------------|
| **Patients** | Array of profiles (Name, Age, Gender, ID, Last Visit, Visits) | GET /patients with pagination & search filtering. |
| **Reports** | High-level metrics for badges and stat counts | Aggregation endpoint for the doctor's metrics. |
| **Revenue** | Array of 7 values mapping to Days | GET /reports/revenue grouped by day. |
| **Appointments**| Daily breakdown by Status | GET /reports/appointments mapping status counts. |

### Development Data
All numerical logic and patients are completely simulated.
- **Patients**: Hardcoded inside patients_state.dart (e.g., Mona Ali, Fatma Ahmed) with static blood types.
- **Reports**: Hardcoded data models inside eports_state.dart simulating 7-day numerical plots (e.g., arrays like [1500, 2200, ...] for revenue and static integers for patient counts).


## 14. Doctor Profile

- **Screen**: 21_doctor_profile (Route: /doctor_profile, File: doctor_profile_screen.dart)

### Doctor Information
- **Data Displayed**: 
  - **Name**: Header text (e.g., Dr. Ahmed Ali) pulled from _profileState.doctorProfile.name.
  - **Role/Specialty**: Displayed in InfoRow (e.g. General Practitioner).
  - **Experience**: Displayed in InfoRow (e.g. 10 Years).
  - **Profile image**: Uses AppLogo currently (No actual avatar implementation exists).

### Clinic Information
- **Data Displayed**: Clinic name, Address, Phone, Consultation fee.
- **Interactivity**: Clicking "Edit Information" opens a Modal Dialog with a form.
- **Validation**:
  - Name: Must match ^[\u0600-\u06FFa-zA-Z0-9\s.,!?-]+$ (Cannot be empty).
  - Phone: Must match ^(010|011|012|015)[0-9]{8}$.
  - Fee: Must parse to a Double > 0.
  - Saves locally to _profileState.updateClinicInfo().

### Working Hours
- **Flow Implementation**:
  - Profile Screen (21_doctor_profile) ? Click **"Edit Working Hours"**.
  - Navigates via context.push(RouteNames.clinicWorkingHours) to  8_clinic_working_hours.
  - User edits hours (adds/removes sessions, triggers overlap logic).
  - Clicks **Save**.
  - The shared WorkingHoursState singleton is mutated natively.
  - Returns to 21_doctor_profile. The profile's _profileState listens to these changes and natively displays the updated hours immediately.

### Payment Methods
- **Implemented**: Cash and Electronic Payment using native CheckboxListTile widgets.
- **Validation**: A user cannot deselect all payment methods. If ctiveMethods == 1 and the user toggles it off, a SnackBar explicitly reads: *"At least one payment method must be selected."* The action is blocked.

### Settings
Only the following items exist in the UI layout (They currently have no functional routing attached):
- **Language**: (UI only, static EN).
- **Notifications**: (UI only).
- **Change Password**: (UI only).
- **Help & Support**: (UI only).

### Logout
- **Confirmation**: Tapping **Log Out** spawns an AlertDialog.
- **Cancel**: Dismisses dialog (Navigator.pop(context)).
- **Confirm**: Closes dialog, then executes context.go(RouteNames.login).
- **Navigation/Auth Clear**: The go() function intrinsically tears down the Flutter navigation stack. The user cannot swipe back or press Android-Back to return to the authenticated dashboard without logging in again.

---

# State Management Architecture

The project currently uses a pure **Singleton ChangeNotifier** architecture tailored for local mock data without a mature backend connection yet.

- **UI State**: Temporary view modifiers (like active tabs, search query string, dropdown open states) are handled natively via Flutter's setState() in StatefulWidget.
- **Shared State**: Housed in lib/core/state/.
  - Classes like AppointmentsState, ProfileState, WorkingHoursState, PatientsState, and ReportsState extend ChangeNotifier.
  - They are implemented as singletons (using a factory constructor).
  - Screens subscribe to them in initState() via .addListener().
- **Models**: Standard Dart Data Classes housed in lib/core/models/ (e.g., Patient, Appointment, ClinicInfo).
- **Repositories & Services**: **NOT IMPLEMENTED.** The ChangeNotifier classes currently act as both the state holder and the mock data repository. When the backend is integrated, Repositories/Services must be built to inject REST API logic.

---

# Status Reference

### Account Status (Registration)
| Status | Meaning | UI Behavior | Allowed Transitions |
|--------|---------|-------------|---------------------|
| **Pending** | Doctor registered but admin hasn't verified credentials. | Redirected to Pending Approval screen. Blocked from dashboard. | Pending ? Approved |
| **Approved**| Admin verified the doctor. | Granted access to Home Dashboard. | Approved |

### Appointment Status (Lifecycle)
| Status | Meaning | UI Behavior | Allowed Transitions |
|--------|---------|-------------|---------------------|
| **Waiting** | Patient in queue. | Orange badge. Button: Start Consultation | Waiting ? In Consultation |
| **In Consultation** | Patient inside clinic room. | Blue badge. Button: Complete Consultation | In Consultation ? Completed |
| **Completed** | Visit finished. | Green badge. Button: Disabled | Terminal state |

### Payment Status
| Status | Meaning | UI Behavior | Allowed Transitions |
|--------|---------|-------------|---------------------|
| **Paid** | Fee settled. | Secondary text block next to status. | N/A |
| **Unpaid** | Fee pending. | Secondary text block next to status. | N/A |

---

# Validation Reference

| Screen | Feature | Validation | User Feedback |
|--------|---------|------------|---------------|
|  2_doctor_register | Phone Number | Must match ^(010\|011\|012\|015)[0-9]{8}$ | Red input border + "Please enter a valid Egyptian phone number" |
|  2_doctor_register | Terms | Checkbox must be true | Disabled "Next" button |
|  3_otp_verification | OTP Code | Must use pinput length (4 digits) | Disabled "Verify" button |
|  6_complete_profile | ID/License | Must select files for ID and Medical License | SnackBar error or disabled button |
|  8_working_hours | Time Overlap | Start time cannot overlap end time of same day | SnackBar: "This time slot overlaps with an existing session." |
|  8_working_hours | Minimum Slot | Start and end cannot be identical | Prevents saving the session |
|  9_booking_settings | Duration | Value must be > 0 | "Invalid duration amount" |
| 21_doctor_profile | Payment Methods | Minimum 1 method active | SnackBar: "At least one payment method must be selected." |
| 21_doctor_profile | Edit Clinic (Name) | ^[\u0600-\u06FFa-zA-Z0-9\s.,!?-]+$ | Form validation: "Invalid name format" |

---

# Dependencies

| Package | Version | Purpose | Used By |
|---------|---------|---------|---------|
| go_router | Any | Declarative URL-based routing/navigation | Entire App Architecture |
| shimmer | ^3.0.0 | Animated skeleton loading states | Patients List, Reports, Profile, Dashboard |
| l_chart | ^1.2.0 | Mathematical rendering of bar/line charts | Reports Screen |
| pinput | ^6.0.2 | 4-digit OTP box | OTP Verification Screen |
| ile_picker | ^11.0.3 | Selecting PDF/Image documents | Complete Profile (Registration) |
| google_fonts | Any | Custom typography implementation | Entire App |
| lutter_svg | Any | Rendering vector graphics | Icons, Empty States |

*(Note: State management uses native Flutter ChangeNotifier; no external package like Provider, Riverpod, or Bloc is installed yet).*

---

# Backend Integration Requirements

### Data Contracts for Backend Developer

1. **Authentication**:
   - POST /auth/register (Phone number).
   - POST /auth/verify-otp (Phone + OTP). Returns JWT Token + Account Status.
2. **Doctor Profile**:
   - GET /doctor/profile returns { name, specialty, experience, image_url, payment_methods: [] }.
3. **Clinic**:
   - GET /clinic/info returns { clinic_name, address, phone, fee }.
   - PUT /clinic/info accepts modifications.
4. **Working Hours**:
   - GET /clinic/schedule returns { Mon: [{start, end}], Tue: [...] }.
   - PUT /clinic/schedule accepts new arrays of sessions.
5. **Booking Settings**:
   - GET /clinic/booking-settings returns { consultation_duration_minutes: int, auto_queue_management: bool }.
6. **Account Status**:
   - GET /doctor/status returns string enum "Pending" or "Approved".
7. **Appointments**:
   - GET /appointments?date=YYYY-MM-DD returns array: [{ id, patient_name, time, status, payment_status, queue_number }].
8. **Patients**:
   - GET /patients?search=xx returns array: [{ id, name, age, gender, phone, last_visit, visit_count, blood_type, allergy }].
9. **Reports (Aggregate)**:
   - GET /reports/summary returns { today_patients, week_patients, total_patients, new_patients, today_appointments, completed, waiting, in_consultation }.
10. **Revenue (Chart Data)**:
    - GET /reports/revenue/weekly returns array of 7 integers [Sun, Mon, ...].
11. **Payment Status**:
    - Embedded inside the Appointment object (String enum "Paid" | "Unpaid").

---

# Frontend vs Backend Responsibility

| Feature | Frontend Responsibility | Backend Responsibility |
|---------|-------------------------|------------------------|
| **UI** | Rendering the exact layout, colors, animations, and skeleton loading screens. | N/A |
| **Navigation** | Routing between screens (go_router) and blocking unauthenticated paths. | Returning correct 401 Unauthorized codes to trigger frontend logouts. |
| **Validation** | Preventing bad inputs (e.g., negative fees, empty strings, overlapping hours) *before* hitting the API. | Enforcing absolute security validation (SQL injection, malicious payloads). |
| **State** | Maintaining fast local UI updates (e.g. changing tab states, debouncing searches). | Storing the absolute Source of Truth in the database. |
| **Auth** | Storing JWT securely. Attaching Bearer tokens to headers. | Generating OTPs, validating OTPs, minting JWTs. |
| **Account Approval** | Reading the status payload and redirecting to the Pending screen if not approved. | Manual Admin portal logic to verify licenses and flip the database boolean. |
| **Working Hours** | Interactive time pickers and visual overlap math. | Saving JSON blobs mapping Days to Time Ranges. |
| **Appointments** | Pulling today's lists, rendering Queue badges, sorting by time. | Querying DB by DoctorID and Date bounds. |
| **Transitions** | Firing PUT requests when "Start Consultation" is tapped and updating UI color instantly. | Mutating the DB status enum and alerting the Patient App. |
| **Payments** | Displaying "Paid" or "Unpaid" string. | Processing actual payment gateways (Stripe/Fawry). |
| **Reports** | Mapping integer arrays to dynamic visual Bar Charts using l_chart. | Calculating heavy database SQL aggregations (SUM/COUNT). |
| **Persistence**| Caching basic preferences (e.g., Theme, Language). | Safely backing up all medical records. |

---

# Development / Sample Data
*The following features currently utilize hardcoded mock data in lib/core/state/ and must be entirely replaced by REST API GET calls:*

1. **Dashboard & Appointments** (_appointmentsState): 7 mock appointments injected into the array (e.g., Mona Ali, Fatma Ahmed). Replaced by GET /appointments.
2. **Patients List & Profile** (_patientsState): 5 mock patient models loaded locally with static IDs, Blood Types, and Allergies. Replaced by GET /patients.
3. **Reports & Charts** (_reportsState): Hardcoded integer arrays (e.g., evenueData: [1500, 2200...]) generating the bar charts. Replaced by GET /reports/....
4. **Doctor Profile & Clinic** (_profileState): Static Dr. Ahmed Ali profile + Nasr City Clinic strings initialized on load. Replaced by GET /doctor/profile.
5. **Working Hours** (_workingHoursState): Hardcoded default Sat-Thu  9:00 - 17:00 baseline. Replaced by GET /clinic/schedule.

---

# Implemented
- Complete responsive UI styling matching the design.
- Declarative Navigation (go_router) with Bottom Tab structures.
- Complete form validation (Phone, Fee, Clinic, Overlaps, Duration).
- Debounced Search input for Patients.
- Dynamic proportional Charting algorithms (l_chart + custom logic).
- Native device integrations (ile_picker, pinput).
- Shimmer loading architecture for slow networks.
- Centralized ChangeNotifier state layout ready for API swapping.

# Backend Integration Required
- OTP SMS Gateway.
- JWT Session generation/handling.
- Admin Panel for "Pending" -> "Approved" logic.
- All CRUD Endpoints listed in the Data Contracts section.

# Known Limitations / TODO
- *Needs verification*: Settings sub-routes (Language, Notifications, Password, Help) are visually implemented on the profile screen but lack attached navigation routes or screens.
- Search algorithm is purely local string-matching; will need to be wired to the API if patient sets exceed 1,000+ records to avoid RAM bloat.

---

# Final Backend Handoff Checklist

- [ ] Authentication response (JWT + Initial Status).
- [ ] Doctor profile data endpoint.
- [ ] Clinic data endpoint (GET/PUT).
- [ ] Working hours endpoint (GET/PUT JSON).
- [ ] Booking settings endpoint (Duration / Auto Queue).
- [ ] Account status endpoint (Pending / Approved).
- [ ] Appointment data endpoint (Paginated by Date).
- [ ] Appointment status endpoint (Mutate Waiting -> Consultation -> Done).
- [ ] Payment status flag included in Appointment objects.
- [ ] Patient data endpoint (Searchable array).
- [ ] Revenue statistics endpoint (7-day aggregation).
- [ ] Patient statistics endpoint (Counts and New Patients).
- [ ] Appointment statistics endpoint (Status aggregation).

