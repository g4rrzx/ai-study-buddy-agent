# AI Study Buddy Agent

Personal AI learning companion yang generate adaptive quiz, track progress, dan bantu belajar lebih efektif.

---

## Deskripsi

AI Study Buddy Agent adalah skill untuk OpenClaw yang membantu proses belajar dengan:
- 📚 Upload materi (PDF, DOCX, TXT) dan auto-extract konten
- 🧩 Generate quiz otomatis dari materi yang diupload
- 📊 Track progress belajar & visualisasi mastery per topik
- 💬 AI Tutor chat untuk tanya jawab tentang materi
- ⏱️ Focus mode (Pomodoro timer) untuk sesi belajar
- 🔔 Smart reminder berdasarkan jadwal ujian/target

---

## Features

| Feature | Description |
|---------|-------------|
| Smart Upload | Upload PDF, DOCX, TXT, atau paste teks — AI auto-extract & identify topik |
| Adaptive Quiz | Quiz generator dengan 3 difficulty level (Easy, Medium, Hard) |
| Progress Tracking | Dashboard visual mastery per topik & weak areas detection |
| AI Tutor Chat | Tanya jawab dengan AI tentang materi yang diupload |
| Focus Mode | Pomodoro timer (25/5) dengan session tracking |
| Smart Reminder | Reminder belajar berdasarkan jadwal & progress |
| History & Analytics | Track semua sesi belajar & generate report |
| Multi-Subject | Support berbagai mata pelajaran/kategori |

---

## Installation

```bash
# Clone atau download skill folder
git clone https://github.com/g4rrzx/ai-study-buddy-agent.git

# Pindahkan ke OpenClaw skills directory
cp -r ai-study-buddy-agent ~/.openclaw/workspace/skills/

# Install dependencies (Python)
pip install -r requirements.txt

# Restart OpenClaw atau reload skills
```

---

## Configuration

Edit `config.json` sesuai kebutuhan:

```json
{
  "studyProfile": {
    "name": "Syzeee",
    "timezone": "Asia/Jakarta",
    "dailyGoal": 60
  },
  "quiz": {
    "defaultDifficulty": "medium",
    "questionsPerQuiz": 10,
    "adaptiveMode": true
  },
  "pomodoro": {
    "workMinutes": 25,
    "breakMinutes": 5,
    "longBreakAfter": 4
  },
  "reminders": {
    "enabled": true,
    "defaultTime": "20:00"
  },
  "notifications": {
    "telegram": true,
    "email": false
  }
}
```

### Config Options

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| `studyProfile.name` | string | - | Nama user untuk personalisasi |
| `studyProfile.timezone` | string | Asia/Jakarta | Timezone untuk reminder |
| `studyProfile.dailyGoal` | number | 60 | Target belajar harian (menit) |
| `quiz.defaultDifficulty` | string | medium | Default difficulty (easy/medium/hard) |
| `quiz.questionsPerQuiz` | number | 10 | Jumlah soal per quiz session |
| `quiz.adaptiveMode` | boolean | true | Enable adaptive difficulty based on performance |
| `pomodoro.workMinutes` | number | 25 | Durasi focus session (menit) |
| `pomodoro.breakMinutes` | number | 5 | Durasi istirahat (menit) |
| `pomodoro.longBreakAfter` | number | 4 | Long break setelah X sessions |
| `reminders.enabled` | boolean | true | Enable smart reminders |
| `reminders.defaultTime` | string | 20:00 | Default reminder time (HH:MM) |
| `notifications.telegram` | boolean | true | Enable Telegram notifications |
| `notifications.email` | boolean | false | Enable email notifications |

---

## Usage

### Upload Materi

```bash
./study_buddy.sh --upload "matematika_aljabar.pdf"
```

### Generate Quiz

```bash
./study_buddy.sh --quiz --topic "Aljabar" --difficulty medium
```

### AI Tutor Chat

```bash
./study_buddy.sh --chat "Jelasin tentang integral parsial"
```

### Start Focus Session

```bash
./study_buddy.sh --focus --duration 25
```

### View Progress

```bash
./study_buddy.sh --progress
```

### Generate Report

```bash
./study_buddy.sh --report weekly
```

---

## Output Example

### Quiz Result
```
📊 Quiz Result - Aljabar Linear
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Score: 8/10 (80%) ⭐⭐⭐⭐
Time: 12 minutes
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ Strong: Matrix Operations (100%)
⚠️  Weak: Eigenvalues (60%)
💡 Recommendation: Review Bab 3.2 - Eigenvalues & Eigenvectors
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Keep it up! 🔥
```

### Progress Dashboard
```
📈 Weekly Progress - Syzeee
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Total Study Time: 8h 45m
Quizzes Completed: 12
Average Score: 78%
Current Streak: 5 days 🔥
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Topic Mastery:
  ✅ Aljabar: 85%
  ✅ Kalkulus: 72%
  ⚠️  Statistik: 58%
  📚 Fisika: 45%
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### AI Tutor Response
```
🤖 AI Tutor:
Integral parsial adalah teknik integrasi yang digunakan 
ketika integrand adalah hasil kali dua fungsi.

Rumus: ∫u dv = uv - ∫v du

Contoh: ∫x·cos(x) dx
  u = x        → du = dx
  dv = cos(x)  → v = sin(x)
  
  = x·sin(x) - ∫sin(x) dx
  = x·sin(x) + cos(x) + C

Mau contoh soal lagi? 📝
```

---

## Project Structure

```
ai-study-buddy-agent/
├── SKILL.md              # This file
├── config.json           # Configuration
├── study_buddy.sh        # Main script
├── WORKFLOW.md           # Workflow documentation
├── README.md             # Project README
├── FIELD_04.txt          # Submission field
├── SUBMISSION.md         # Submission guide
├── requirements.txt      # Python dependencies
├── history/              # Learning session history
│   └── YYYYMMDD_HHMM.json
├── materials/            # Uploaded materials (metadata)
│   └── topics.json
└── screenshots/          # Demo screenshots
    ├── 01_project_structure.png
    ├── 02_upload_materi.png
    ├── 03_quiz_mode.png
    ├── 04_progress_dashboard.png
    └── 05_ai_tutor_chat.png
```

---

## Requirements

- OpenClaw runtime
- Python 3.8+
- `pip` packages:
  - `openclaw-sdk` (for OpenClaw integration)
  - `PyPDF2` (PDF parsing)
  - `python-docx` (DOCX parsing)
  - `requests` (API calls)
  - `jq` (JSON parsing for shell scripts)
- Internet connection
- OpenClaw API access

---

## API Integration

Skill ini menggunakan OpenClaw API untuk:
- LLM calls untuk quiz generation & AI tutor
- Message delivery untuk notifications
- Session management untuk focus mode

---

## License

MIT-0 · MIT No Attribution

Free to use, modify, and redistribute. No attribution required.

---

## Author

**Tegar Andriansyah** (@g4rrzx)

- GitHub: https://github.com/g4rrzx
- LinkedIn: https://linkedin.com/in/tegar86
- X/Twitter: https://x.com/g4rrzx
- Website: https://g4rrzx.my.id

---

## Changelog

### v1.0.0
- Initial release
- Smart material upload & topic extraction
- Adaptive quiz generator (3 difficulty levels)
- Progress tracking & dashboard
- AI Tutor chat integration
- Pomodoro focus mode
- Smart reminders
- Weekly report generator
- Multi-subject support
