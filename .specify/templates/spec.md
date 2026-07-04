# Sponsor Match Engine

## Overview
This feature matches athletes with potential sponsors using an AI model (Google Gemini or Ollama).

## Requirements
- Accept athlete and audience demographics as input.
- Return exactly 6 ranked sponsor recommendations.
- Include match score, reasoning, and pitch angles.

## Technical Details
- Implemented in Next.js API Route `src/app/api/match/route.ts`.