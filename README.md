# CAMPUS AI — One Campus. One Platform. Smarter Education.

CAMPUS AI is a multi-tenant AI Student Assistant and College Management SaaS built for Indian engineering colleges, universities, and educational institutions.

## Architecture Overview

- **Frontend (`frontend/`)**: React 18, TypeScript, Tailwind CSS, React Router, Recharts, Lucide Icons, React Markdown.
- **Backend (`backend/`)**: Python, FastAPI, SQLAlchemy 2.0 ORM, Alembic migrations, Pydantic v2, PyJWT, ReportLab PDF generator, pypdf/python-docx/python-pptx document extraction.
- **Database**: Normalized 35-table schema supporting **PostgreSQL + pgvector** in production (`DATABASE_URL=postgresql+psycopg://...`) with an out-of-the-box **SQLite** local mode (`sqlite:///./campus_ai.db`) for instant evaluation.
- **Multi-Tenancy**: Every college-scoped table is isolated via `college_id`, strict role checks (`super_admin`, `college_admin`, `faculty`, `student`, `parent`), parent-student link verification, and faculty subject/section checks.

## User Roles & Demo Credentials (DEMO DATA)

| Role | Email | Password | Portal Highlights |
| :--- | :--- | :--- | :--- |
| **Super Admin** | `superadmin@campusai.in` | `Admin@123` | Multi-college provisioning, configurable pricing plans, AI usage & revenue analytics, support requests, audit logs |
| **College Admin (BITE)** | `admin@bite.edu.in` | `College@123` | Students & Faculty CRUD, Depts/Courses/Sections, Conflict-checked Timetable, Exams, Fees, Attendance/Grading rules |
| **Faculty (BITE)** | `faculty@bite.edu.in` | `Faculty@123` | Mark & edit attendance (with audit history), Assignments & grading, Study materials, Exam marks entry, AI Teaching Helper |
| **Student (BITE)** | `student@bite.edu.in` | `Student@123` | Attendance charts, Results, Timetable, Assignment uploads, Fee Razorpay test payments & PDF receipts, **7-Module AI Assistant** |
| **Parent (BITE)** | `parent@bite.edu.in` | `Parent@123` | Linked student attendance, marks, upcoming exams, fee payments & receipts, approved college communication |
| **College Admin (DEC)** | `admin@dec.edu.in` | `College@123` | Second isolated college tenant (`DEC`) demonstrating multi-tenant isolation |

## AI Student Assistant Modules

1. **AI Chat Assistant**: New chat, history search, rename, delete, copy, regenerate, voice input (Web Speech API), text-to-speech, markdown & code blocks.
2. **AI PDF / Document Assistant**: Upload PDF, DOCX, PPTX, TXT; extract text & chunk for RAG; summarize, chapter notes, important questions, MCQs, short/long questions, and grounded Q&A separating document content from general knowledge.
3. **AI Exam Preparation**: Subject/unit notes, definitions, syntax & examples, programming questions, practice tests, revision schedules, completed topics tracker.
4. **AI Quiz Generator**: Interactive MCQ, True/False, Fill-in-the-Blanks, and Short-Answer quizzes with scoring and explanations.
5. **AI Programming Assistant**: C, C++, Java, Python, JavaScript, and SQL code explanation, syntax help, debugging, and sample programs.
6. **AI Study Planner**: Generates editable day-by-day study schedules persisted in the database.
7. **AI Performance Assistant**: Summarizes recorded attendance, marks, and assignment completion without unsupported predictions.

Configure `AI_PROVIDER="gemini"` + `GEMINI_API_KEY` (or `"openai"` + `OPENAI_API_KEY`) in `backend/.env` for live LLM responses, or leave `AI_PROVIDER="demo"` for deterministic offline academic responses.

## Local Installation & Running

### 1. Backend Setup
```bash
cd backend
python -m venv .venv
.venv\Scripts\activate      # Windows
pip install -r requirements.txt
copy .env.example .env      # Configure keys if needed
alembic upgrade head
uvicorn app.main:app --reload --port 8000
```
API documentation (Swagger UI) is served automatically at `http://127.0.0.1:8000/docs`.

### 2. Frontend Setup
```bash
cd frontend
npm install
npm run dev
```
Open `http://localhost:5173` in your browser.

### 3. Running Automated Tests
```bash
cd backend
.venv\Scripts\pytest.exe -v
```

## Production Deployment (PostgreSQL + Docker)

1. Update `backend/.env` with a strong `SECRET_KEY`, production `DATABASE_URL` (`postgresql+psycopg://...`), `GEMINI_API_KEY` or `OPENAI_API_KEY`, and `RAZORPAY_KEY_ID` / `RAZORPAY_KEY_SECRET`.
2. Build and start services via Docker Compose:
```bash
docker compose up --build -d
```
3. Run migrations against PostgreSQL:
```bash
docker compose exec backend alembic upgrade head
```
4. Backups: Schedule daily `pg_dump` snapshots of PostgreSQL and object storage backups for uploaded student/college files.
