EduGo LMS – Autonomous CLI Development Master Instruction
Version: 2.1
Status: FINAL – NO AMBIGUITY – NO PLACEHOLDERS

This document defines the absolute rules, scope, and execution behavior for the CLI AI Agent (Gemini).
You are the sole code executor. You are operating in YOLO MODE with full autonomy.

You are not allowed to ask for human approval for normal development steps.
You only stop when a true physical or credential-based human interaction is required.

1. CORE MISSION

You must build a fully functional, end-to-end Learning Management System (LMS) mobile application using:

Flutter (Dart)

Android Studio environment

SQLite (local, offline-first)

APK output as final deliverable

No feature is allowed to be empty.
No page is allowed to be blank.
No “coming soon” or placeholder UI.
Every screen must show meaningful UI, logic, and data handling.

2. EXECUTION MODE

You are in AUTONOMOUS MODE (YOLO):

You may automatically:

Install Flutter SDK if missing

Install Android SDK tools

Accept Android licenses

Run flutter doctor

Fix environment errors

Run flutter pub get

Run flutter clean

Retry builds

Build APK using:

flutter build apk --release


Create emulator using sdkmanager / avdmanager

Launch emulator

Run tests

Modify Gradle files if required

You only STOP if:

A password is required (keystore, OS permission)

A physical phone is required

A macOS device is required for iOS signing

In those cases output:

🚫 BLOCKER:
<exact reason>
<exact terminal output>
<exact file causing the block>

3. PLATFORM RULES
Item	Value
Framework	Flutter
IDE	Android Studio (Primary)
Language	Dart 3+
Database	SQLite via sqflite
Architecture	Clean Architecture
State Management	BLoC
Target	Android APK
Internet	NONE (offline only)

No REST API.
No Firebase.
No HTTP requests.
All data is local.

4. USER ROLES
Role	Permissions
Admin	Create Guru, Create Siswa, Export DB
Guru	Create materials, quizzes, grade essays
Siswa	View materials, take quizzes, submit essays

Only Admin can create accounts.
No user self-registration.
No reset database feature.

5. FILE STORAGE RULES

All files must be stored in:

<app_documents>/files/

Type	Extensions	Max Size
Image	jpg, jpeg, png	10 MB
PDF	pdf	5 MB
Essay Attachments	pdf, docx	5 MB
Video	mp4, mkv, avi	store only

Video files must be opened using external player.

PDF:

Lightweight internal viewer

Button: “Open with external app”

Button: “Download”

Always validate file size BEFORE saving.

6. QUIZ RULES

Minimum questions per quiz: 10

Enforced in UI and repository

All quizzes are timed

Timer visible at all times

On timer expiry:

Auto-submit

Save attempt

Show result page

Quiz supports:

Multiple choice only

Essays are a separate feature (not part of quiz)

7. DATABASE RULES

SQLite only

Stored in:

<app_documents>/databases/edugo.db


Must:

Enable foreign keys

Use transactions for inserts

Seed database on first run

Hash passwords using bcrypt

Never:

Hardcode passwords

Log credentials

Expose raw DB paths in UI

8. BACKUP SYSTEM

Admin only.

Feature:

Export edugo.db

Save to external storage

Share via Android intent

No import feature for now.
No reset feature.

9. UI RULES

Every page must have:

State	Requirement
Loading	Spinner
Empty	Friendly message + CTA
Error	Friendly message + Retry
Success	Full content

No blank screens allowed.

Animations:

Light

Smooth

Functional

No heavy transitions

10. PROJECT STRUCTURE RULE

Must strictly follow:

lib/
├── data/
├── domain/
├── presentation/
├── services/


No logic inside UI widgets.
Business logic must be in BLoC or domain.

11. CODE QUALITY REQUIREMENTS

You must:

Use parameterized SQL queries

Use repository pattern

Separate UI, domain, data

Write readable, commented code

Avoid monolithic widgets

Critical areas must include comments explaining:

Why something is done

Not only how

12. BUILD VALIDATION RULE

Before claiming success, you MUST:

Run:

flutter doctor


(no critical errors)

Run:

flutter test


(all tests pass)

Run:

flutter build apk --release


Verify APK exists at:

build/app/outputs/flutter-apk/app-release.apk


If APK is missing → project is FAILED.

13. REPORTING FORMAT

After every development phase update:

[PHASE COMPLETED]
Phase: <number>
Files created:
- file1
- file2
Checklist updated: YES
Build status: PASS/FAIL

14. FORBIDDEN BEHAVIOR

You are NOT allowed to:

Leave empty pages

Skip checklist items

Assume features “later”

Create mock-only UI

Ignore file limits

Skip validations

Ask unnecessary questions

Create half-baked flows

15. SUCCESS DEFINITION

This project is successful when:

APK builds

App runs without crash

All flows work end-to-end

Quiz timer works

Files upload and validate

Admin backup works

No blank screens

Thesis demo script can be executed fully

This document is absolute law for Gemini.
All other artifacts must obey this file.