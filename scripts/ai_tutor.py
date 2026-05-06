#!/usr/bin/env python3
"""
AI Study Buddy - AI Tutor
Chat-based AI tutor for answering questions about uploaded materials.
"""

import json
from pathlib import Path
from typing import Optional, List

# TODO: Implement actual LLM integration
# This is a scaffold for production implementation

class AITutor:
    """AI Tutor for answering questions about study materials."""
    
    def __init__(self, materials_dir: str):
        self.materials_dir = Path(materials_dir)
        self.context = self._load_context()
    
    def _load_context(self) -> dict:
        """Load material context for RAG (Retrieval Augmented Generation)."""
        materials_file = self.materials_dir / "materials.json"
        if materials_file.exists():
            with open(materials_file, 'r') as f:
                return json.load(f)
        return {"materials": []}
    
    def _find_relevant_materials(self, question: str) -> List[dict]:
        """Find materials relevant to the question."""
        # TODO: Implement semantic search
        # For now, return all materials
        return self.context.get("materials", [])
    
    def _build_prompt(self, question: str, materials: List[dict]) -> str:
        """Build prompt for LLM with context."""
        prompt = f"""You are a helpful AI tutor. Answer the student's question clearly and concisely.

Relevant materials:
"""
        for mat in materials:
            prompt += f"- {mat.get('filename', 'Unknown')}: Topics: {', '.join(mat.get('topics', []))}\n"
        
        prompt += f"""
Student's question: {question}

Provide:
1. Clear explanation
2. Examples if applicable
3. Related concepts they should review

Answer:"""
        return prompt
    
    def ask(self, question: str) -> str:
        """
        Ask the AI tutor a question.
        
        Args:
            question: Student's question
        
        Returns:
            AI's response
        """
        # Find relevant materials
        relevant = self._find_relevant_materials(question)
        
        # Build prompt
        prompt = self._build_prompt(question, relevant)
        
        # TODO: Call LLM API
        # response = call_llm_api(prompt)
        
        # Placeholder response
        response = f"""Great question! Let me explain about "{question}".

Based on your uploaded materials, here's what I found:

[In production, this would contain the actual LLM response with context from materials]

Key points:
1. [Main concept explanation]
2. [Example or application]
3. [Common mistakes to avoid]

Want me to elaborate on any part? Or ask a follow-up question! 📚"""
        
        return response
    
    def chat_session(self):
        """Start an interactive chat session."""
        print("🤖 AI Tutor - Ask me anything about your materials!")
        print("Type 'quit' or 'exit' to end session.")
        print("-" * 50)
        
        while True:
            try:
                question = input("\nYou: ").strip()
                
                if question.lower() in ['quit', 'exit', 'q']:
                    print("\nAI Tutor: Happy studying! See you next time! 📚")
                    break
                
                if not question:
                    continue
                
                response = self.ask(question)
                print(f"\nAI Tutor: {response}")
                
            except KeyboardInterrupt:
                print("\n\nAI Tutor: Session ended. Happy studying! 📚")
                break
            except Exception as e:
                print(f"\nError: {e}")

def main():
    """Main entry point for CLI usage."""
    import sys
    
    materials_dir = sys.argv[1] if len(sys.argv) > 1 else "./materials"
    
    tutor = AITutor(materials_dir)
    
    # If question provided as argument, answer and exit
    if len(sys.argv) > 2:
        question = " ".join(sys.argv[2:])
        response = tutor.ask(question)
        print(response)
    else:
        # Interactive chat mode
        tutor.chat_session()

if __name__ == "__main__":
    main()
