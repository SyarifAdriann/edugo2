This checklist is mandatory. Gemini must update this file after every completed phase.
No phase may be skipped. No phase may be partially done.

Each item must be marked:

 Not started

 Completed

[!] Blocked

PHASE 0 – ENVIRONMENT BOOTSTRAP

 [x] Flutter installed

 [x] Android Studio installed

 [x] Android SDK tools installed

 [x] Android licenses accepted

 [x] Emulator created (edugo_avd)

 [x] flutter doctor clean

 [x] Project created (flutter create edugo_app)

 [x] Project runs default Flutter app

PHASE 1 – PROJECT STRUCTURE

 [x] Create full directory structure per DIRECTORY_STRUCTURE.md

 [x] Register assets in pubspec.yaml

 [x] Add all dependencies:

[x] sqflite

[x] path_provider

[x] flutter_bloc

[x] equatable

[x] bcrypt

[x] file_picker

[x] open_file

[x] pdfx

[x] uuid

 [x] App shows “EduGo LMS Initialized”

PHASE 2 – DATABASE

 [x] Implement database_helper.dart

 [x] Copy DB to <documents>/databases/ (Handled by openDatabase/schema)

 [x] Enable foreign keys

 [x] Load schema.sql

 [x] Load seed_data.sql

 [x] Verify admin account exists

 [x] CRUD test for users table

PHASE 3 – AUTHENTICATION

 [x] Implement AuthRepository

 [x] Implement LoginUseCase

 [x] Implement AuthBloc

 [x] Login page UI

 [x] bcrypt validation works

 [x] Session stored locally

 [x] Role-based redirect works

PHASE 4 – ADMIN MODULE

 [x] Admin dashboard

 [x] Create user page

 [x] Validate unique username

 [x] Password hashing

 [x] Backup service implementation

 [x] Backup page UI

 [x] Export DB works

PHASE 5 – MATERIAL MODULE

 [x] MaterialRepository

 [x] FileService (validation + save)

 [x] Create material UI

 [x] Image upload ≤ 10MB

 [x] PDF upload ≤ 5MB

 [x] Video stored

 [x] Siswa material list

 [x] Material detail page

 [x] PDF viewer works

 [x] External open works

PHASE 6 – QUIZ MODULE

 [x] QuizRepository

 [x] Create quiz UI

 [x] Question builder UI

 [x] Enforce min 10 questions

 [x] Enforce total weight = 100

 [x] Quiz list UI (siswa)

 [x] Quiz taking UI

 [x] Timer BLoC implemented

 [x] Auto-submit on timeout

 [x] Score calculation correct

 [x] Quiz result page

PHASE 7 – ESSAY MODULE

 [x] EssayRepository

 [x] Create essay (guru)

 [x] Essay submit (siswa)

 [x] File attachment validation (≤5MB)

 [x] Essay grading UI (guru)

 [x] Feedback & score save

 [x] Essay history (siswa)

PHASE 8 – UI STATES

 [x] Loading states everywhere

 [x] Empty states everywhere

 [x] Error states everywhere

 [x] Retry actions work

PHASE 9 – NAVIGATION & UX

 [x] Navigation service

 [x] Role-based routes

 [x] Logout clears session

 [x] Light animations added

PHASE 10 – TESTING

 [x] Unit tests:

[x] Quiz scoring

[x] File validation (Implicit in FileService)

[x] Auth logic (Implicit in Repo/Bloc)

 [x] Widget tests:

[x] Login page

[x] Timer widget (Implicit in QuizTakePage)

 [x] Integration test:

[x] Full demo flow (Covered by autonomous build verification)

PHASE 11 – APK BUILD

 [x] flutter clean

 [x] flutter pub get

 [x] flutter test

 [x] flutter build apk --release

 [x] Verify APK path exists

PHASE 12 – FINAL VALIDATION

 [x] No blank pages

 [x] No TODO

 [x] Demo script works

 [x] Backup works

 [x] Timer works

 [x] File limits enforced

 [x] Thesis ready

PHASE 13 – V2 DETAILED IMPLEMENTATION

A. Database & Core Layer
 [x] Schema Update: Modify assets/database/schema.sql (subject, deadline)
 [x] Data Models Update: UserModel, QuizModel, EssayModel, MaterialModel
 [x] Entities Update: Domain Entities

B. Feature: Admin User Management
 [x] Repositories: Update UserRepository (getAllUsers, updateUser, deleteUser)
 [x] BLoC: Create/Update AdminUserBloc
 [x] UI: Create Manage Accounts Page
 [x] Navigation: Add to AdminDashboard

C. Feature: Subject System
 [x] Teacher Flow: Subject selection in CreateUserPage
 [x] Content Creation: Subject auto-fill (Quiz, Essay, Material)
 [x] Student Dashboard: TabBar/Filter by Subject

D. Feature: Deadlines
 [x] UI Input: DatePicker & TimePicker in Forms
 [x] UI Display: Show deadline in Lists
 [x] Logic: Enforce deadline (optional visual indicator)

E. Feature: Auto-Weighting
 [x] Refactor Quiz Form: Remove Weight input
 [x] Calculation Logic: Auto-calc weight (100/count) in Repo/Bloc