#!/bin/bash

###############################################################################
# AI Study Buddy Agent - Main CLI Entry Point
# 
# Personal AI learning companion untuk quiz, progress tracking, dan AI tutor
#
# Usage:
#   ./study_buddy.sh --upload "file.pdf"
#   ./study_buddy.sh --quiz --topic "Math" --difficulty medium
#   ./study_buddy.sh --chat "Jelasin integral parsial"
#   ./study_buddy.sh --focus --duration 25
#   ./study_buddy.sh --progress
#   ./study_buddy.sh --report weekly
#
# Author: Tegar Andriansyah (@g4rrzx)
# License: MIT-0
###############################################################################

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Directories
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HISTORY_DIR="$SCRIPT_DIR/history"
MATERIALS_DIR="$SCRIPT_DIR/materials"
CONFIG_FILE="$SCRIPT_DIR/config.json"

# Create directories if not exist
mkdir -p "$HISTORY_DIR" "$MATERIALS_DIR"

# Load config
if [ -f "$CONFIG_FILE" ]; then
    STUDY_NAME=$(jq -r '.studyProfile.name' "$CONFIG_FILE" 2>/dev/null || echo "User")
    DAILY_GOAL=$(jq -r '.studyProfile.dailyGoal' "$CONFIG_FILE" 2>/dev/null || echo "60")
    DEFAULT_DIFFICULTY=$(jq -r '.quiz.defaultDifficulty' "$CONFIG_FILE" 2>/dev/null || echo "medium")
    QUESTIONS_PER_QUIZ=$(jq -r '.quiz.questionsPerQuiz' "$CONFIG_FILE" 2>/dev/null || echo "10")
else
    STUDY_NAME="User"
    DAILY_GOAL="60"
    DEFAULT_DIFFICULTY="medium"
    QUESTIONS_PER_QUIZ="10"
fi

# Helper functions
print_header() {
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${CYAN}🧠 AI Study Buddy${NC}"
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

show_help() {
    print_header
    echo ""
    echo -e "${PURPLE}Usage:${NC}"
    echo "  ./study_buddy.sh [COMMAND] [OPTIONS]"
    echo ""
    echo -e "${PURPLE}Commands:${NC}"
    echo "  --upload <file>      Upload materi (PDF, DOCX, TXT)"
    echo "  --quiz               Generate quiz dari materi"
    echo "  --chat <question>    Tanya AI Tutor"
    echo "  --focus [duration]   Start Pomodoro session (default: 25 min)"
    echo "  --progress           Show progress dashboard"
    echo "  --report <period>    Generate report (daily/weekly/monthly)"
    echo "  --help               Show this help message"
    echo ""
    echo -e "${PURPLE}Quiz Options:${NC}"
    echo "  --topic <name>       Topic untuk quiz"
    echo "  --difficulty <level> Difficulty: easy, medium, hard"
    echo "  --count <number>     Jumlah soal (default: $QUESTIONS_PER_QUIZ)"
    echo ""
    echo -e "${PURPLE}Examples:${NC}"
    echo "  ./study_buddy.sh --upload matematika.pdf"
    echo "  ./study_buddy.sh --quiz --topic Aljabar --difficulty medium"
    echo "  ./study_buddy.sh --chat 'Jelasin integral parsial'"
    echo "  ./study_buddy.sh --focus 25"
    echo "  ./study_buddy.sh --progress"
    echo ""
}

# Upload function
do_upload() {
    local file="$1"
    
    if [ -z "$file" ]; then
        print_error "File path required!"
        echo "Usage: ./study_buddy.sh --upload <file.pdf>"
        exit 1
    fi
    
    if [ ! -f "$file" ]; then
        print_error "File not found: $file"
        exit 1
    fi
    
    print_header
    echo ""
    print_info "Uploading: $file"
    
    # Get file extension
    local ext="${file##*.}"
    ext=$(echo "$ext" | tr '[:upper:]' '[:lower:]')
    
    # Validate extension
    case "$ext" in
        pdf|docx|txt|md)
            print_success "Valid file format: .$ext"
            ;;
        *)
            print_error "Unsupported format: .$ext"
            print_info "Supported: PDF, DOCX, TXT, MD"
            exit 1
            ;;
    esac
    
    # Simulate upload & analysis (in real implementation, call Python script)
    echo ""
    echo -e "${CYAN}Processing...${NC}"
    
    # Create metadata
    local filename=$(basename "$file")
    local timestamp=$(date -u +"%Y-%m-%dT%H:%M:%S+07:00")
    local word_count=$(wc -w < "$file" 2>/dev/null || echo "0")
    
    # Save to materials
    local material_file="$MATERIALS_DIR/materials.json"
    if [ ! -f "$material_file" ]; then
        echo '{"materials":[]}' > "$material_file"
    fi
    
    # Add material entry (simplified - in production use jq properly)
    print_success "Material uploaded!"
    echo ""
    echo -e "${GREEN}📚 Material Info:${NC}"
    echo "  Filename: $filename"
    echo "  Size: $(wc -c < "$file") bytes"
    echo "  Words: ~$word_count"
    echo "  Uploaded: $timestamp"
    echo ""
    print_info "Ready for quiz! Use: ./study_buddy.sh --quiz --topic <topic>"
}

# Quiz function
do_quiz() {
    local topic=""
    local difficulty="$DEFAULT_DIFFICULTY"
    local count="$QUESTIONS_PER_QUIZ"
    
    # Parse arguments
    while [[ $# -gt 0 ]]; do
        case $1 in
            --topic)
                topic="$2"
                shift 2
                ;;
            --difficulty)
                difficulty="$2"
                shift 2
                ;;
            --count)
                count="$2"
                shift 2
                ;;
            *)
                shift
                ;;
        esac
    done
    
    if [ -z "$topic" ]; then
        print_error "Topic required!"
        echo "Usage: ./study_buddy.sh --quiz --topic <topic>"
        exit 1
    fi
    
    print_header
    echo ""
    print_info "Generating quiz..."
    echo "  Topic: $topic"
    echo "  Difficulty: $difficulty"
    echo "  Questions: $count"
    echo ""
    
    # Simulate quiz generation (in real implementation, call Python script with LLM)
    echo -e "${CYAN}📝 Quiz: $topic${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    
    for i in $(seq 1 $count); do
        echo "Q$i. [Sample question about $topic...]"
        echo "   A) Option A"
        echo "   B) Option B"
        echo "   C) Option C"
        echo "   D) Option D"
        echo ""
    done
    
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    print_info "In production: Quiz will be interactive with LLM grading!"
}

# Chat function
do_chat() {
    local question="$1"
    
    if [ -z "$question" ]; then
        print_error "Question required!"
        echo "Usage: ./study_buddy.sh --chat 'Your question'"
        exit 1
    fi
    
    print_header
    echo ""
    print_info "Asking AI Tutor..."
    echo ""
    echo -e "${PURPLE}🤖 AI Tutor:${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "Great question! Let me explain about: $question"
    echo ""
    echo "[AI response would appear here - in production this]"
    echo "[calls the LLM API with context from uploaded materials]"
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    print_info "In production: Full AI response with context!"
}

# Focus mode function
do_focus() {
    local duration="${1:-25}"
    
    print_header
    echo ""
    print_info "Starting Focus Session!"
    echo "  Duration: $duration minutes"
    echo "  Mode: Pomodoro"
    echo ""
    echo -e "${CYAN}⏱️  Focus time! Stay concentrated!${NC}"
    echo ""
    echo "Tip: Close distractions, focus on ONE task only."
    echo ""
    
    # In production: actual countdown timer
    print_info "Timer would start now (countdown for $duration minutes)"
    echo ""
    echo "When done: ./study_buddy.sh --progress"
}

# Progress function
do_progress() {
    print_header
    echo ""
    print_info "Loading progress dashboard..."
    echo ""
    
    # Count history files
    local session_count=$(ls -1 "$HISTORY_DIR"/*.json 2>/dev/null | wc -l || echo "0")
    
    echo -e "${GREEN}📈 Progress Dashboard - $STUDY_NAME${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "  Total Sessions: $session_count"
    echo "  Daily Goal: $DAILY_GOAL minutes"
    echo "  Current Streak: 0 days (start learning!)"
    echo ""
    echo "  Topic Mastery:"
    echo "    📚 No materials uploaded yet"
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    print_info "Upload materials and take quizzes to see progress!"
}

# Report function
do_report() {
    local period="${1:-weekly}"
    
    print_header
    echo ""
    print_info "Generating $period report..."
    echo ""
    
    echo -e "${PURPLE}📊 $period Report${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "Period: Last 7 days"
    echo ""
    echo "Summary:"
    echo "  - Study Time: 0 minutes"
    echo "  - Quizzes Taken: 0"
    echo "  - Average Score: N/A"
    echo ""
    echo "Recommendations:"
    echo "  - Upload your first material to get started!"
    echo "  - Set a daily goal and track your progress"
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
}

# Main command router
main() {
    if [ $# -eq 0 ]; then
        show_help
        exit 0
    fi
    
    case "$1" in
        --upload)
            shift
            do_upload "$@"
            ;;
        --quiz)
            shift
            do_quiz "$@"
            ;;
        --chat)
            shift
            do_chat "$@"
            ;;
        --focus)
            shift
            do_focus "$@"
            ;;
        --progress)
            do_progress
            ;;
        --report)
            shift
            do_report "$@"
            ;;
        --help|-h)
            show_help
            ;;
        *)
            print_error "Unknown command: $1"
            echo ""
            show_help
            exit 1
            ;;
    esac
}

# Run main
main "$@"
