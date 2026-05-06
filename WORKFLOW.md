# 🔄 AI Study Buddy - Workflow

Diagram alur kerja dan penjelasan bagaimana AI Study Buddy Agent bekerja.

---

## 📊 Overview Workflow

```
┌─────────────────────────────────────────────────────────────────────────┐
│                        AI STUDY BUDDY WORKFLOW                          │
└─────────────────────────────────────────────────────────────────────────┘

    ┌──────────────┐
    │   START      │
    └──────┬───────┘
           │
           ▼
    ┌──────────────────┐
    │  User Command    │
    │  (--upload,      │
    │   --quiz,        │
    │   --chat, etc)   │
    └──────┬───────────┘
           │
           ▼
    ┌──────────────────────────────────────────┐
    │           COMMAND ROUTER                 │
    │  study_buddy.sh parses & routes command  │
    └──────┬───────────────────────────────────┘
           │
    ┌──────┴──────┬─────────────┬──────────────┬──────────────┐
    │             │             │              │              │
    ▼             ▼             ▼              ▼              ▼
┌────────┐  ┌──────────┐  ┌─────────┐  ┌──────────┐  ┌──────────┐
│ UPLOAD │  │   QUIZ   │  │  CHAT   │  │  FOCUS   │  │ PROGRESS │
└───┬────┘  └────┬─────┘  └────┬────┘  └────┬─────┘  └────┬─────┘
    │            │             │            │             │
    ▼            ▼             ▼            ▼             ▼
┌────────┐  ┌──────────┐  ┌─────────┐  ┌──────────┐  ┌──────────┐
│ Parse  │  │ Generate │  │  Call   │  │  Start   │  │  Query   │
│  PDF/  │  │  Questions│  │  LLM    │  │  Timer   │  │ History │
│  DOCX  │  │  (LLM)   │  │  Tutor  │  │  Session │  │  & Calc  │
└───┬────┘  └────┬─────┘  └────┬────┘  └────┬─────┘  └────┬─────┘
    │            │             │            │             │
    ▼            ▼             ▼            ▼             ▼
┌────────┐  ┌──────────┐  ┌─────────┐  ┌──────────┐  ┌──────────┐
│ Extract│  │  Deliver │  │ Receive │  │  Track   │  │ Display  │
│ Topics │  │   Quiz   │  │ Response│  │ Progress│  │ Dashboard│
└───┬────┘  └────┬─────┘  └────┬────┘  └────┬─────┘  └────┬─────┘
    │            │             │            │             │
    └────────────┴─────────────┴────────────┴─────────────┘
                              │
                              ▼
                    ┌─────────────────┐
                    │  Save to        │
                    │  history/       │
                    │  (JSON)         │
                    └────────┬────────┘
                             │
                             ▼
                    ┌─────────────────┐
                    │  Send Response  │
                    │  (Telegram/     │
                    │   CLI Output)   │
                    └────────┬────────┘
                             │
                             ▼
                    ┌─────────────────┐
                    │      END        │
                    └─────────────────┘
```

---

## 🔀 Detailed Workflows

### 1️⃣ Upload Materi Workflow

```
User: ./study_buddy.sh --upload "matematika_aljabar.pdf"
         │
         ▼
┌─────────────────────────┐
│  1. Validate File       │
│     - Check file exists │
│     - Check extension   │
│     - Check file size   │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  2. Parse Document      │
│     - PDF → PyPDF2      │
│     - DOCX → python-docx│
│     - TXT → direct read │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  3. Extract Content     │
│     - Get full text     │
│     - Clean formatting  │
│     - Split by sections │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  4. AI Topic Analysis   │
│     - Call LLM API      │
│     - Identify topics   │
│     - Categorize subject│
│     - Detect difficulty │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  5. Save Metadata       │
│     - materials/topics.json │
│     - Store:            │
│       • filename        │
│       • topics[]        │
│       • subject         │
│       • upload_date     │
│       • word_count      │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  6. Response to User    │
│     "✅ Uploaded!       │
│      Topics detected:   │
│      - Aljabar Linear   │
│      - Matriks          │
│      - Vektor           │
│      Ready for quiz! 📚"│
└─────────────────────────┘
```

---

### 2️⃣ Quiz Generation Workflow

```
User: ./study_buddy.sh --quiz --topic "Aljabar" --difficulty medium
         │
         ▼
┌─────────────────────────┐
│  1. Load Material       │
│     - Read topics.json  │
│     - Find matching     │
│     - Get content text  │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  2. Check Config        │
│     - questionsPerQuiz  │
│     - defaultDifficulty │
│     - adaptiveMode      │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  3. Generate Quiz       │
│     - Call LLM API      │
│     - Prompt:           │
│       "Generate 10      │
│        medium questions │
│        about Aljabar..."│
│     - Format: JSON      │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  4. Parse Quiz Data     │
│     - question          │
│     - options[]         │
│     - correct_answer    │
│     - explanation       │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  5. Deliver Quiz        │
│     - Show questions    │
│     - One by one or    │
│       all at once       │
│     - Collect answers   │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  6. Grade Quiz          │
│     - Compare answers   │
│     - Calculate score   │
│     - Per-topic breakdown│
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  7. Save to History     │
│     - history/          │
│       YYYYMMDD_HHMM.json│
│     - Store:            │
│       • score           │
│       • time_taken      │
│       • weak_topics[]   │
│       • answers[]       │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  8. Show Result         │
│     "📊 Score: 8/10     │
│      ✅ Strong: Matrix  │
│      ⚠️  Weak: Eigen    │
│      💡 Review Bab 3.2" │
└─────────────────────────┘
```

---

### 3️⃣ AI Tutor Chat Workflow

```
User: ./study_buddy.sh --chat "Jelasin integral parsial"
         │
         ▼
┌─────────────────────────┐
│  1. Get Context         │
│     - Load uploaded     │
│       materials         │
│     - Find relevant     │
│       topics            │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  2. Build Prompt        │
│     - System: "You are  │
│       a helpful tutor"  │
│     - Context: material │
│       content           │
│     - User: question    │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  3. Call LLM API        │
│     - Send prompt       │
│     - Get response      │
│     - Handle errors     │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  4. Format Response     │
│     - Add emojis        │
│     - Format equations  │
│     - Add examples      │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  5. Send to User        │
│     "🤖 AI Tutor:       │
│      Integral parsial   │
│      adalah..."         │
└─────────────────────────┘
            │
            ▼
┌─────────────────────────┐
│  6. Save Chat History   │
│     - Append to session │
│     - For context in    │
│       follow-up chats   │
└─────────────────────────┘
```

---

### 4️⃣ Focus Mode (Pomodoro) Workflow

```
User: ./study_buddy.sh --focus --duration 25
         │
         ▼
┌─────────────────────────┐
│  1. Start Timer         │
│     - Countdown 25 min  │
│     - Show progress     │
│     - Play sound when  │
│       done              │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  2. Track Session       │
│     - Start timestamp   │
│     - End timestamp     │
│     - Actual duration   │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  3. Break Reminder      │
│     "⏰ Break time!     │
│      Take 5 min rest"   │
│     - Start break timer │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  4. Save to History     │
│     - Session data      │
│     - Update daily      │
│       total             │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  5. Update Streak       │
│     - Check if today    │
│       goal met          │
│     - Increment streak  │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  6. Show Summary        │
│     "✅ Session done!   │
│      Total today: 50min │
│      Streak: 5 days 🔥" │
└─────────────────────────┘
```

---

### 5️⃣ Progress Dashboard Workflow

```
User: ./study_buddy.sh --progress
         │
         ▼
┌─────────────────────────┐
│  1. Load History        │
│     - Read all files    │
│       from history/     │
│     - Parse JSON data   │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  2. Aggregate Data      │
│     - Total study time  │
│     - Quizzes completed │
│     - Average score     │
│     - Current streak    │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  3. Calculate Mastery   │
│     - Per topic         │
│     - Based on quiz     │
│       performance       │
│     - Weighted average  │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  4. Detect Weaknesses   │
│     - Topics < 60%      │
│     - Recent decline    │
│     - Flag for review   │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  5. Generate Report     │
│     - Format as text    │
│     - Add emojis        │
│     - Add recommendations│
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│  6. Display Dashboard   │
│     "📈 Weekly Progress │
│      Total: 8h 45m      │
│      Quizzes: 12        │
│      Avg: 78%           │
│      Streak: 5 🔥       │
│      ..."               │
└─────────────────────────┘
```

---

## 📎 Data Flow

### History File Structure (history/YYYYMMDD_HHMM.json)

```json
{
  "sessionId": "abc123",
  "timestamp": "2026-05-06T12:00:00+07:00",
  "type": "quiz",
  "topic": "Aljabar Linear",
  "difficulty": "medium",
  "score": 8,
  "totalQuestions": 10,
  "timeTaken": 720,
  "weakTopics": ["Eigenvalues"],
  "strongTopics": ["Matrix Operations"],
  "answers": [
    {
      "question": "What is...",
      "userAnswer": "A",
      "correctAnswer": "A",
      "isCorrect": true
    }
  ]
}
```

### Materials Metadata (materials/topics.json)

```json
{
  "materials": [
    {
      "filename": "matematika_aljabar.pdf",
      "uploadedAt": "2026-05-06T10:00:00+07:00",
      "topics": ["Aljabar Linear", "Matriks", "Vektor"],
      "subject": "Mathematics",
      "wordCount": 5420,
      "difficulty": "intermediate"
    }
  ]
}
```

---

## 🔧 Error Handling

| Error | Handling |
|-------|----------|
| File not found | Show error message, suggest correct path |
| Invalid file format | List supported formats (PDF, DOCX, TXT) |
| API rate limit | Retry with exponential backoff |
| LLM timeout | Show cached response or suggest retry |
| Invalid command | Show help menu with available commands |

---

## 🚀 Performance Optimization

1. **Caching**: Cache LLM responses for common questions
2. **Batch Processing**: Process multiple quiz questions in one API call
3. **Lazy Loading**: Load history files on-demand, not all at once
4. **Compression**: Compress old history files (>30 days)

---

**This workflow ensures a smooth, efficient, and user-friendly learning experience!** 📚✨
