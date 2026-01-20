This structure is mandatory.
Gemini must follow this exactly.
No files outside this structure unless required by Flutter tooling.

edugo_app/
│
├── android/                          # Android Studio / Gradle config
├── ios/                              # iOS config (optional, not required to build APK)
├── build/                            # Flutter build output
├── pubspec.yaml
├── pubspec.lock
├── README.md
│
├── assets/
│   ├── database/
│   │   ├── schema.sql                # Full DB schema
│   │   └── seed_data.sql             # Initial seed (admin + sample data)
│   └── images/                       # Static UI assets (icons, logos)
│
├── docs/
│   ├── GEMINI.md
│   ├── gemini_kickstart_v2.1.md
│   ├── PRD.md
│   ├── DIRECTORY_STRUCTURE.md
│   ├── DATABASE_SCHEMA.md
│   ├── COMPLETE_FEATURES_SPEC.md
│   ├── CLI_SETUP_GUIDE.md
│   ├── DEVELOPMENT_CHECKLIST.md
│   ├── TEST_PLAN.md
│   ├── THESIS_DEFENSE_PACKAGE.md
│   └── README.md                     # Thesis-level documentation
│
├── lib/
│   ├── main.dart
│   │
│   ├── data/                         # Data layer
│   │   ├── database/
│   │   │   ├── database_helper.dart  # SQLite singleton manager
│   │   │   └── migrations/           # Future-proof DB upgrades
│   │   │
│   │   ├── models/                   # Data models (DTOs)
│   │   │   ├── user_model.dart
│   │   │   ├── quiz_model.dart
│   │   │   ├── question_model.dart
│   │   │   ├── material_model.dart
│   │   │   ├── essay_model.dart
│   │   │   └── attempt_model.dart
│   │   │
│   │   ├── repositories/             # Implementation of domain repositories
│   │   │   ├── auth_repository_impl.dart
│   │   │   ├── user_repository_impl.dart
│   │   │   ├── quiz_repository_impl.dart
│   │   │   ├── material_repository_impl.dart
│   │   │   └── essay_repository_impl.dart
│   │
│   ├── domain/                       # Business logic
│   │   ├── entities/
│   │   │   ├── user.dart
│   │   │   ├── quiz.dart
│   │   │   ├── question.dart
│   │   │   ├── material.dart
│   │   │   ├── essay.dart
│   │   │   └── attempt.dart
│   │   │
│   │   ├── repositories/             # Abstract repository interfaces
│   │   │   ├── auth_repository.dart
│   │   │   ├── user_repository.dart
│   │   │   ├── quiz_repository.dart
│   │   │   ├── material_repository.dart
│   │   │   └── essay_repository.dart
│   │   │
│   │   ├── usecases/                 # Application use cases
│   │   │   ├── login_usecase.dart
│   │   │   ├── create_user_usecase.dart
│   │   │   ├── create_quiz_usecase.dart
│   │   │   ├── submit_quiz_usecase.dart
│   │   │   ├── upload_material_usecase.dart
│   │   │   ├── submit_essay_usecase.dart
│   │   │   └── grade_essay_usecase.dart
│   │
│   ├── presentation/                 # UI Layer
│   │   ├── blocs/
│   │   │   ├── auth/
│   │   │   │   ├── auth_bloc.dart
│   │   │   │   ├── auth_event.dart
│   │   │   │   └── auth_state.dart
│   │   │   │
│   │   │   ├── quiz/
│   │   │   │   ├── quiz_bloc.dart
│   │   │   │   ├── quiz_event.dart
│   │   │   │   └── quiz_state.dart
│   │   │   │
│   │   │   ├── material/
│   │   │   │   ├── material_bloc.dart
│   │   │   │   ├── material_event.dart
│   │   │   │   └── material_state.dart
│   │   │   │
│   │   │   ├── essay/
│   │   │   │   ├── essay_bloc.dart
│   │   │   │   ├── essay_event.dart
│   │   │   │   └── essay_state.dart
│   │   │   │
│   │   │   └── timer/
│   │   │       ├── timer_bloc.dart
│   │   │       ├── timer_event.dart
│   │   │       └── timer_state.dart
│   │   │
│   │   ├── pages/
│   │   │   ├── login_page.dart
│   │   │   ├── admin/
│   │   │   │   ├── admin_dashboard.dart
│   │   │   │   ├── create_user_page.dart
│   │   │   │   └── backup_page.dart
│   │   │   │
│   │   │   ├── guru/
│   │   │   │   ├── guru_dashboard.dart
│   │   │   │   ├── material_form_page.dart
│   │   │   │   ├── quiz_form_page.dart
│   │   │   │   ├── essay_grading_page.dart
│   │   │   │   └── quiz_results_page.dart
│   │   │   │
│   │   │   ├── siswa/
│   │   │   │   ├── siswa_dashboard.dart
│   │   │   │   ├── material_list_page.dart
│   │   │   │   ├── quiz_list_page.dart
│   │   │   │   ├── quiz_take_page.dart
│   │   │   │   ├── quiz_result_page.dart
│   │   │   │   ├── essay_submit_page.dart
│   │   │   │   └── essay_history_page.dart
│   │   │   │
│   │   │   └── common/
│   │   │       ├── loading_page.dart
│   │   │       ├── error_page.dart
│   │   │       └── empty_state_page.dart
│   │   │
│   │   └── widgets/
│   │       ├── file_picker_widget.dart
│   │       ├── timer_widget.dart
│   │       ├── material_card.dart
│   │       ├── quiz_card.dart
│   │       └── user_form_widget.dart
│   │
│   ├── services/
│   │   ├── file_service.dart         # Save, validate, open files
│   │   ├── backup_service.dart       # Admin DB export
│   │   └── navigation_service.dart
│
├── test/
│   ├── unit/
│   │   ├── quiz_scoring_test.dart
│   │   ├── auth_test.dart
│   │   └── file_validation_test.dart
│   │
│   ├── widget/
│   │   ├── quiz_timer_widget_test.dart
│   │   └── login_page_test.dart
│   │
│   └── integration/
│       └── full_flow_test.dart

STRUCTURE RULES

data/ must never import presentation/

domain/ must not know about Flutter

presentation/ only talks to domain/ via usecases and blocs

File system access only through services/file_service.dart

DB access only through data/database/database_helper.dart

Violating these means architecture failure.