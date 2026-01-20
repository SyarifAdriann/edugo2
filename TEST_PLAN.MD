This document ensures the application is fully functional, stable, and thesis-defense ready.

All tests must pass before the project is considered complete.

1. TESTING LEVELS
Level	Purpose
Unit Test	Validate business logic and core functions
Widget Test	Validate UI behavior and interactions
Integration Test	Validate full end-to-end user flows
Manual Test	Validate UX, edge cases, and thesis demo readiness
2. UNIT TESTS
2.1 Authentication Tests

File: test/unit/auth_test.dart

Test cases:

Valid username + correct password → success

Valid username + wrong password → failure

Nonexistent username → failure

Password is stored hashed (not equal to plain)

Session record created on login

Session deleted on logout

2.2 Quiz Scoring Tests

File: test/unit/quiz_scoring_test.dart

Test cases:

10 questions, all correct → score = 100

10 questions, half correct → score = 50

Weight sum not equal to 100 → repository rejects save

Less than 10 questions → repository rejects quiz creation

Timer expiry triggers auto-submit

Score saved in quiz_attempts

2.3 File Validation Tests

File: test/unit/file_validation_test.dart

Test cases:

Image 9MB → accepted

Image 11MB → rejected

PDF 4MB → accepted

PDF 6MB → rejected

Unsupported extension → rejected

File saved in Documents folder

DB stores relative file path only

3. WIDGET TESTS
3.1 Login Page

File: test/widget/login_page_test.dart

Test cases:

Empty fields → show validation error

Invalid credentials → error message

Valid login → navigation occurs

3.2 Timer Widget

File: test/widget/quiz_timer_widget_test.dart

Test cases:

Timer displays correct start time

Timer counts down correctly

Timer reaches zero

Auto-submit event fired

Timer stops after submit

4. INTEGRATION TEST

File: test/integration/full_flow_test.dart

Simulates the entire thesis demo:

Login as Admin

Create Guru account

Create Siswa account

Logout

Login as Guru

Create Material (with image + PDF)

Create Quiz with 10 questions

Logout

Login as Siswa

View Material

Take Quiz

Wait for timer expiry (auto-submit)

View result

Submit Essay

Logout

Login as Guru

Grade Essay

Logout

Login as Admin

Backup database

Verify DB file exported

Pass condition:

No crashes

All transitions succeed

Data persists across logins

5. MANUAL TESTING (BLACK-BOX)
5.1 UI & UX
Item	Expected
No data	Empty state + CTA
Slow DB load	Loading spinner
DB error	Error message + Retry
Navigation	No dead ends
5.2 File Handling
Case	Result
Oversized file	Rejected + message
Wrong extension	Rejected
Valid file	Saved correctly
External open	App chooser opens
5.3 Quiz
Case	Result
Less than 10 questions	Cannot save quiz
Weight ≠ 100	Cannot save quiz
Timer runs out	Auto-submit
Back button	Prevent cheating or warn
5.4 Backup
Case	Result
Admin export	DB copied
Permission denied	Error + Retry
Non-admin tries	Access denied
6. PERFORMANCE
Item	Target
App startup	< 3 seconds
DB operations	< 500ms
File copy	< 2 seconds (10MB)
7. ACCEPTANCE CHECK

Before thesis defense:

 All unit tests pass

 All widget tests pass

 Integration test passes

 APK builds successfully

 APK runs on emulator

 Demo script executable

 Backup verified

 Timer verified