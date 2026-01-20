EduGo LMS is a fully offline-first mobile Learning Management System built using Flutter and SQLite.
This project is designed for:

Undergraduate Thesis (Skripsi)

Mobile Programming Course Project

It is production-complete, end-to-end functional, and APK-ready.

1. Key Characteristics

100% Offline (No Internet, No API, No Cloud)

Flutter + Android Studio

SQLite local database

Clean Architecture + BLoC

Role-based system:

Admin

Guru

Siswa

No empty pages

No placeholder logic

Full CRUD everywhere

APK export supported

2. Technology Stack
Component	Tech
Framework	Flutter
Language	Dart 3
IDE	Android Studio
Database	SQLite (sqflite)
State Management	BLoC
File Storage	App Documents Folder
Platform Target	Android APK
3. Project Setup
3.1 Clone or Create Project
git clone <your-repository>
cd edugo_app


or

flutter create edugo_app
cd edugo_app

3.2 Install Dependencies
flutter pub get

3.3 Verify Environment
flutter doctor


All issues must be fixed before continuing.

4. Run Application

Launch emulator:

emulator -avd edugo_avd


Run app:

flutter run


Expected:

App launches successfully

Login screen appears

5. Build APK
flutter build apk --release


APK will be generated at:

build/app/outputs/flutter-apk/app-release.apk


This APK is your final thesis artifact.

6. Default Credentials (from seed_data.sql)
Role	Username	Password
Admin	admin	admin123

Passwords are hashed using bcrypt internally.

7. File Storage Rules

All files are stored locally:

<app_documents>/files/

Type	Allowed	Max Size
Image	jpg, jpeg, png	10 MB
PDF	pdf	5 MB
Essay Attachment	pdf, docx	5 MB
Video	mp4, mkv, avi	stored only
8. Database Location
<app_documents>/databases/edugo.db


Backup:

Admin only

Export to external storage

Shareable

9. Quiz Rules

Multiple choice only

Minimum 10 questions

Timer mandatory

Auto-submit when time ends

Weight sum must be 100

10. Development Control

Gemini CLI:

Full autonomous execution

Auto dependency install

Auto SDK install

Auto environment fix

Auto APK build

Controlled by:

docs/GEMINI.md
docs/gemini_kickstart_v2.1.md

11. Demo Flow (Thesis Defense)

Login as Admin

Create Guru account

Create Siswa account

Login as Guru

Upload material

Create quiz (10 questions)

Login as Siswa

View material

Take quiz → timer expires → auto-submit

Submit essay

Login as Guru → grade essay

Login as Admin → backup DB

12. Success Criteria

Project is complete when:

APK builds

App runs without crash

All roles work

No blank screens

Backup works

Timer works

File limits enforced

Demo flow passes