This document defines every screen, every flow, every edge case, and guarantees the application is 100% end-to-end functional.

1. GLOBAL BEHAVIOR

All screens must support:

State	UI
Loading	Centered CircularProgressIndicator
Empty	Icon + message + action button
Error	Message + Retry button
Success	Full UI

No page may show a blank Scaffold.

2. AUTHENTICATION FLOW
Login Page

Fields:

Username

Password

Behavior:

Validate non-empty

Compare password via bcrypt

On success → save session → redirect based on role

On fail → error message

Empty state:

None (always form)

3. ADMIN FEATURES
3.1 Admin Dashboard

Buttons:

Create User

Manage Accounts (NEW)

Backup Database

Logout

3.2 Create User Page

Fields:

Username

Password

Role (Guru / Siswa)

Subject (Dropdown) - VISIBLE ONLY IF Role = Guru

Full name

Rules:

Username must be unique

Password must be hashed

Subject is mandatory for Guru

Show success snackbar

3.3 Manage Accounts Page (NEW)

List of all users (excluding currently logged-in Admin).

Actions:

Edit: Change Full Name, Password (reset), Subject (for Guru). Cannot change Username or Role.

Delete: Remove user. Warning: "Deleting a Guru deletes all their created content."

Search/Filter: Optional.

Subject (Mata Pelajaran) logic:

Admin assigns Subject when creating/editing Guru.

Siswa does not have a specific subject (they see all).

3.4 Backup Page

Button:

Export Database

Behavior:

Copy edugo.db

Save to external storage

Show success path

Share intent option

Errors:

Permission denied → show message + retry

4. GURU FEATURES
4.1 Guru Dashboard

Buttons:

Create Material

Create Quiz

Create Essay

Grade Essays

Logout

Empty:

If no data → show explanation + CTA

4.2 Create Material

Fields:

Title

Description

Text content

Subject (Auto-filled from Guru's profile, Read-only)

Image (optional)

PDF (optional)

Video (optional)

Validation:

Image ≤ 10MB (jpg/png/jpeg)

PDF ≤ 5MB

Video: any size

Stored in:

<documents>/files/

4.3 Create Quiz

Fields:

Title

Duration (minutes)

Deadline (Date + Time Picker) (NEW)

Subject (Auto-filled from Guru's profile, Read-only)

After saving quiz:

Redirect to Question Builder

4.4 Question Builder

Rules:

Minimum 10 questions

Each question:

Text

Options A–D

Correct answer

Weight: Auto-calculated (100 / total_questions) - Hidden from UI.

Validation:

Total questions ≥ 10

Sum of weights = 100 (Handled by auto-calc)

Cannot save until valid.

4.5 Create Essay

Fields:

Title

Description

Deadline (Date + Time Picker) (NEW)

Subject (Auto-filled from Guru's profile, Read-only)

4.6 Grade Essays

List:

Pending submissions

Tappable item → grading page

Grading Page:

Read answer

Download/open attachment

Enter score + feedback

Save

5. SISWA FEATURES
5.1 Siswa Dashboard

Layout:

TabBar or Filter Chips: [All] [Matematika] [Bahasa Indonesia] [IPA] ...

Buttons (per subject context):

View Materials

Take Quiz

Submit Essay

Logout

5.2 Material List

Filtered by selected Subject.

Card:

Title

Guru name

Subject

Open material

Material View:

Text

Image preview

PDF viewer + open external

Video open external

5.3 Quiz List

Filtered by selected Subject.

Card:

Title

Duration

Deadline

State:

If now > deadline → "Expired" (Disabled)

If already attempted → show "Completed"

Else → "Start"

5.4 Quiz Taking Page

Components:

Question card

Options A–D

Timer widget (top)

Behavior:

Save answers locally

When timer reaches 0 → auto-submit

On submit → calculate score → show result

5.5 Quiz Result Page

Show:

Score

Correct count

Total questions

Date

5.6 Essay Submit Page

Fields:

Essay selection

Answer text

File attachment (pdf/docx ≤ 5MB)

Validation:

Check if now > deadline → Error "Submission closed"

Submit → save → success snackbar

5.7 Essay History Page

Show:

Submitted

Graded

Score

Feedback

6. FILE SERVICE BEHAVIOR

Before saving any file:

Check extension → Check size → Copy to Documents → Save relative path in DB


On failure:

Show exact error (size too large, format not allowed)

7. TIMER SYSTEM

Managed by BLoC

Uses Timer.periodic

On expire:

Cancel timer

Trigger SubmitQuizEvent

Insert quiz_attempt

Navigate to result page

8. EMPTY STATE TEXTS
Screen	Message
No materials	“Belum ada materi untuk mata pelajaran ini.”
No quizzes	“Belum ada kuis tersedia.”
No essays	“Belum ada tugas esai.”
No submissions	“Belum ada kiriman dari siswa.”
9. ERROR HANDLING

All repositories must:

Wrap DB errors

Return failure result

UI shows friendly message + retry
