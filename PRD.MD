1. PROJECT OVERVIEW

EduGo LMS is a fully offline-first Learning Management System mobile application designed for:

Undergraduate thesis (Skripsi)

Mobile Programming course project

The app must run end-to-end without any internet connection using:

Flutter

Android Studio

SQLite

Local file storage

The final output must be a working APK.

2. GOALS

Provide a complete LMS experience:

Materials

Quizzes

Essay submissions

Grading

Role-based access

Demonstrate mastery of:

Mobile programming

Clean architecture

Local database management

Offline system design

Be demo-ready for thesis defense.

3. PLATFORM & TECH STACK
Item	Value
Platform	Mobile
Framework	Flutter
IDE	Android Studio
Language	Dart 3+
Database	SQLite (sqflite)
Architecture	Clean Architecture
State Management	BLoC
Network	NONE (offline only)
Storage	App Documents Folder
4. USER ROLES
Role	Capabilities
Admin	Create/View/Edit/Delete Users, Export Database
Guru	Upload materials, Create quizzes, Grade essays (Subject Locked)
Siswa	View materials, Take quizzes, Submit essays (Subject Filtered)

Only Admin can create accounts.
Admin can manage (View/Edit/Delete) all accounts.
No user self-registration.
No reset database feature.

5. AUTHENTICATION

Username + password

Passwords stored using bcrypt hashing

Session stored locally

Auto-login allowed until logout

6. SUBJECT SYSTEM (NEW)

Content is segregated by Subject (Mata Pelajaran).

Guru accounts are assigned a specific Subject (e.g., Matematika, Bahasa Indonesia, IPA) during creation by Admin.

Guru can only create content (Materials, Quizzes, Essays) for their assigned Subject.

Siswa dashboard is organized by Subject tabs/filters.

7. ADMIN USER MANAGEMENT (NEW)

Admin can view a list of all users.

Admin can edit user details (Full Name, Subject, Password).

Admin can delete users (Cascade delete: Deleting a Guru deletes all their content).

8. MATERIAL MANAGEMENT
Guru:

Create material (Subject auto-filled):

Title

Description

Text content

Image upload (optional)

PDF attachment (optional)

Video attachment (optional)

File Rules:
Type	Extensions	Max Size
Image	jpg, jpeg, png	10 MB
PDF	pdf	5 MB
Video	mp4, mkv, avi	no limit (stored only)

Files stored in:

<documents>/files/


PDF:

Lightweight internal viewer

Button: Open externally

Button: Download

Video:

Only “Open with external app”

9. QUIZ SYSTEM

Quiz is multiple-choice only

Minimum questions: 10

Timer required

Timer always visible

Deadlines supported (cannot attempt after deadline)

Auto-weighting: Questions automatically weighted (100 / count) - No manual weight input.

On timer expiry:

Auto-submit

Save attempt

Show result page

10. ESSAY SYSTEM

Essay is separate from quizzes.

Deadlines supported (cannot submit after deadline)

Siswa:

Write essay

Attach file (pdf/docx, max 5MB)

Guru:

View submissions

Grade manually

Add feedback

Save score

10. DATABASE

SQLite stored in:

<documents>/databases/edugo.db


Must:

Use foreign keys

Use transactions

Seed initial data

Hash passwords

11. BACKUP SYSTEM

Admin-only:

Export edugo.db

Save to external storage

Share via Android intent

No import feature.
No reset database.

12. UI/UX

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

13. OFFLINE CONFIRMATION

App must:

Work 100% offline

Never attempt internet access

Never use APIs

14. ACCEPTANCE CRITERIA

App is considered complete if:

Builds APK successfully

Runs on emulator

All features work

No blank pages

Admin can export DB and Manage Users

Subject logic is enforced

Deadlines are enforced

Quiz timer works

File limits enforced

Demo script executable end-to-end
