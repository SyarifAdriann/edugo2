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
