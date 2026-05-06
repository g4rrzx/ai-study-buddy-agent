# 📸 AI Study Buddy - Screenshots

Demo screenshots untuk dokumentasi project dan submission ke Mimo xiaomi.

---

## Daftar Screenshots

### 1. `01_help_command.png`
**Command:** `./study_buddy.sh --help`

**Menampilkan:**
- Daftar semua command yang tersedia
- Options untuk quiz generation
- Examples penggunaan

**Kegunaan:** Menunjukkan CLI interface yang user-friendly dan lengkap.

---

### 2. `02_quiz_mode.png`
**Command:** `./study_buddy.sh --quiz --topic "Aljabar Linear" --difficulty medium --count 5`

**Menampilkan:**
- Quiz generation dari topik spesifik
- Difficulty level selection (easy/medium/hard)
- Multiple choice format (A, B, C, D)

**Kegunaan:** Demonstrasi adaptive quiz generator feature.

---

### 3. `03_ai_tutor_chat.png`
**Command:** `./study_buddy.sh --chat "Jelasin tentang integral parsial"`

**Menampilkan:**
- AI Tutor chat interface
- Context-aware responses
- Natural language Q&A

**Kegunaan:** Menunjukkan AI-powered tutoring capability.

---

### 4. `04_progress_dashboard.png`
**Command:** `./study_buddy.sh --progress`

**Menampilkan:**
- Total study sessions
- Daily goal tracking
- Current streak
- Topic mastery breakdown

**Kegunaan:** Visual progress tracking dan analytics dashboard.

---

### 5. `05_focus_mode.png`
**Command:** `./study_buddy.sh --focus 25`

**Menampilkan:**
- Pomodoro timer initiation
- Session duration settings
- Focus mode tips

**Kegunaan:** Demonstrasi productivity feature dengan Pomodoro technique.

---

## Cara Regenerate Screenshots

Jika perlu update screenshots:

```bash
# Run commands dan capture output
./study_buddy.sh --help > /tmp/help_output.txt 2>&1
./study_buddy.sh --quiz --topic "Test" --difficulty medium > /tmp/quiz_output.txt 2>&1
./study_buddy.sh --chat "Test question" > /tmp/chat_output.txt 2>&1
./study_buddy.sh --progress > /tmp/progress_output.txt 2>&1
./study_buddy.sh --focus 25 > /tmp/focus_output.txt 2>&1

# Generate images dengan Python script
python3 /tmp/create_screenshots.py
```

---

## Spesifikasi Gambar

- **Format:** PNG
- **Background:** Dark theme (#1a1a2e)
- **Font:** Monospace (DejaVu Sans Mono / Liberation Mono)
- **Dimensions:** ~800x400px (auto-adjusted based on content)
- **Style:** Terminal/CLI aesthetic

---

**All screenshots ready for Mimo submission!** ✅
