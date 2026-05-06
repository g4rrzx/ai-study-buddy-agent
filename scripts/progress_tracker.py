#!/usr/bin/env python3
"""
AI Study Buddy - Progress Tracker
Track and analyze learning progress from history data.
"""

import json
from datetime import datetime, timedelta
from pathlib import Path
from typing import Dict, List

def load_history(history_dir: str) -> List[dict]:
    """Load all history files from directory."""
    history_path = Path(history_dir)
    sessions = []
    
    for file in history_path.glob("*.json"):
        with open(file, 'r') as f:
            sessions.append(json.load(f))
    
    return sessions

def calculate_streak(sessions: List[dict]) -> int:
    """Calculate current learning streak (consecutive days)."""
    if not sessions:
        return 0
    
    # Get unique dates
    dates = set()
    for session in sessions:
        timestamp = session.get('timestamp', '')
        if timestamp:
            date_str = timestamp.split('T')[0]
            dates.add(date_str)
    
    if not dates:
        return 0
    
    # Sort dates
    sorted_dates = sorted(list(dates), reverse=True)
    
    # Count consecutive days
    streak = 1
    today = datetime.now().date()
    
    for i, date_str in enumerate(sorted_dates):
        if i == 0:
            continue
        
        try:
            current_date = datetime.strptime(date_str, "%Y-%m-%d").date()
            prev_date = datetime.strptime(sorted_dates[i-1], "%Y-%m-%d").date()
            
            if (prev_date - current_date).days == 1:
                streak += 1
            else:
                break
        except:
            continue
    
    return streak

def calculate_mastery(sessions: List[dict]) -> Dict[str, float]:
    """Calculate mastery percentage per topic."""
    topic_scores = {}
    topic_counts = {}
    
    for session in sessions:
        if session.get('type') != 'quiz':
            continue
        
        topic = session.get('topic', 'Unknown')
        score = session.get('score', 0)
        total = session.get('totalQuestions', 1)
        
        percentage = (score / total) * 100
        
        if topic not in topic_scores:
            topic_scores[topic] = 0
            topic_counts[topic] = 0
        
        topic_scores[topic] += percentage
        topic_counts[topic] += 1
    
    # Calculate average
    mastery = {}
    for topic in topic_scores:
        mastery[topic] = topic_scores[topic] / topic_counts[topic]
    
    return mastery

def generate_dashboard(sessions: List[dict], user_name: str) -> str:
    """Generate progress dashboard as text."""
    total_sessions = len(sessions)
    total_study_time = sum(s.get('timeTaken', 0) for s in sessions) / 60  # minutes
    quizzes_completed = sum(1 for s in sessions if s.get('type') == 'quiz')
    
    # Average score
    quiz_sessions = [s for s in sessions if s.get('type') == 'quiz']
    avg_score = 0
    if quiz_sessions:
        total_score = sum(s.get('score', 0) / s.get('totalQuestions', 1) * 100 for s in quiz_sessions)
        avg_score = total_score / len(quiz_sessions)
    
    streak = calculate_streak(sessions)
    mastery = calculate_mastery(sessions)
    
    # Build dashboard
    dashboard = []
    dashboard.append(f"📈 Progress Dashboard - {user_name}")
    dashboard.append("━" * 50)
    dashboard.append("")
    dashboard.append(f"  Total Sessions: {total_sessions}")
    dashboard.append(f"  Total Study Time: {total_study_time:.0f} minutes")
    dashboard.append(f"  Quizzes Completed: {quizzes_completed}")
    dashboard.append(f"  Average Score: {avg_score:.1f}%")
    dashboard.append(f"  Current Streak: {streak} days {'🔥' if streak > 0 else ''}")
    dashboard.append("")
    
    if mastery:
        dashboard.append("  Topic Mastery:")
        for topic, score in sorted(mastery.items(), key=lambda x: x[1], reverse=True):
            emoji = "✅" if score >= 80 else "⚠️ " if score >= 60 else "📚"
            dashboard.append(f"    {emoji} {topic}: {score:.1f}%")
    else:
        dashboard.append("  Topic Mastery:")
        dashboard.append("    📚 No materials uploaded yet")
    
    dashboard.append("")
    dashboard.append("━" * 50)
    
    return "\n".join(dashboard)

def main():
    """Main entry point for CLI usage."""
    import sys
    
    history_dir = sys.argv[1] if len(sys.argv) > 1 else "./history"
    user_name = sys.argv[2] if len(sys.argv) > 2 else "User"
    
    sessions = load_history(history_dir)
    dashboard = generate_dashboard(sessions, user_name)
    
    print(dashboard)

if __name__ == "__main__":
    main()
