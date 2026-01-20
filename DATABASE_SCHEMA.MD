Database file location (must be enforced in code):

<app_documents>/databases/edugo.db


All tables must use:

INTEGER PRIMARY KEY AUTOINCREMENT

FOREIGN KEY constraints

PRAGMA foreign_keys = ON

created_at, updated_at timestamps where relevant

1. users

Stores Admin, Guru, and Siswa accounts.

Field	Type	Notes
id	INTEGER PK	Auto increment
username	TEXT	Unique
password_hash	TEXT	bcrypt hash
role	TEXT	ENUM: admin, guru, siswa
full_name	TEXT	
subject	TEXT	Nullable. Required for Guru.
created_at	TEXT	ISO datetime
2. materials

Learning materials created by Guru.

Field	Type
id	INTEGER PK
title	TEXT
description	TEXT
subject	TEXT	Copied from Guru
text_content	TEXT
image_path	TEXT
pdf_path	TEXT
video_path	TEXT
guru_id	INTEGER FK → users(id)
created_at	TEXT
3. quizzes
Field	Type
id	INTEGER PK
title	TEXT
subject	TEXT	Copied from Guru
duration_minutes	INTEGER
deadline	TEXT	ISO datetime (NEW)
guru_id	INTEGER FK
created_at	TEXT
4. questions
Field	Type
id	INTEGER PK
quiz_id	INTEGER FK
question_text	TEXT
option_a	TEXT
option_b	TEXT
option_c	TEXT
option_d	TEXT
correct_option	TEXT
weight	REAL	Auto-calculated (100/count)
5. quiz_attempts
Field	Type
id	INTEGER PK
quiz_id	INTEGER FK
siswa_id	INTEGER FK
score	REAL
submitted_at	TEXT
6. quiz_answers
Field	Type
id	INTEGER PK
attempt_id	INTEGER FK
question_id	INTEGER FK
selected_option	TEXT
7. essays
Field	Type
id	INTEGER PK
title	TEXT
description	TEXT
subject	TEXT	Copied from Guru
deadline	TEXT	ISO datetime (NEW)
guru_id	INTEGER FK
created_at	TEXT
8. essay_submissions
Field	Type
id	INTEGER PK
essay_id	INTEGER FK
siswa_id	INTEGER FK
answer_text	TEXT
attachment_path	TEXT
score	REAL
feedback	TEXT
submitted_at	TEXT
graded_at	TEXT
9. sessions
Field	Type
id	INTEGER PK
user_id	INTEGER FK
login_time	TEXT

Used for local session persistence.

schema.sql
PRAGMA foreign_keys = ON;

-- ======================
-- USERS
-- ======================
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    role TEXT NOT NULL CHECK(role IN ('admin','guru','siswa')),
    full_name TEXT NOT NULL,
    subject TEXT,
    created_at TEXT NOT NULL
);

-- ======================
-- MATERIALS
-- ======================
CREATE TABLE materials (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    description TEXT,
    subject TEXT NOT NULL,
    text_content TEXT,
    image_path TEXT,
    pdf_path TEXT,
    video_path TEXT,
    guru_id INTEGER NOT NULL,
    created_at TEXT NOT NULL,
    FOREIGN KEY (guru_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ======================
-- QUIZZES
-- ======================
CREATE TABLE quizzes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    subject TEXT NOT NULL,
    duration_minutes INTEGER NOT NULL,
    deadline TEXT,
    guru_id INTEGER NOT NULL,
    created_at TEXT NOT NULL,
    FOREIGN KEY (guru_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ======================
-- QUESTIONS
-- ======================
CREATE TABLE questions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    quiz_id INTEGER NOT NULL,
    question_text TEXT NOT NULL,
    option_a TEXT NOT NULL,
    option_b TEXT NOT NULL,
    option_c TEXT NOT NULL,
    option_d TEXT NOT NULL,
    correct_option TEXT NOT NULL CHECK(correct_option IN ('A','B','C','D')),
    weight REAL NOT NULL,
    FOREIGN KEY (quiz_id) REFERENCES quizzes(id) ON DELETE CASCADE
);

-- ======================
-- QUIZ ATTEMPTS
-- ======================
CREATE TABLE quiz_attempts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    quiz_id INTEGER NOT NULL,
    siswa_id INTEGER NOT NULL,
    score REAL NOT NULL,
    submitted_at TEXT NOT NULL,
    FOREIGN KEY (quiz_id) REFERENCES quizzes(id) ON DELETE CASCADE,
    FOREIGN KEY (siswa_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ======================
-- QUIZ ANSWERS
-- ======================
CREATE TABLE quiz_answers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    attempt_id INTEGER NOT NULL,
    question_id INTEGER NOT NULL,
    selected_option TEXT NOT NULL CHECK(selected_option IN ('A','B','C','D')),
    FOREIGN KEY (attempt_id) REFERENCES quiz_attempts(id) ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE
);

-- ======================
-- ESSAYS
-- ======================
CREATE TABLE essays (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    description TEXT,
    subject TEXT NOT NULL,
    deadline TEXT,
    guru_id INTEGER NOT NULL,
    created_at TEXT NOT NULL,
    FOREIGN KEY (guru_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ======================
-- ESSAY SUBMISSIONS
-- ======================
CREATE TABLE essay_submissions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    essay_id INTEGER NOT NULL,
    siswa_id INTEGER NOT NULL,
    answer_text TEXT,
    attachment_path TEXT,
    score REAL,
    feedback TEXT,
    submitted_at TEXT NOT NULL,
    graded_at TEXT,
    FOREIGN KEY (essay_id) REFERENCES essays(id) ON DELETE CASCADE,
    FOREIGN KEY (siswa_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ======================
-- SESSIONS
-- ======================
CREATE TABLE sessions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    login_time TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
