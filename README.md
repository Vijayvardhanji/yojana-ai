# YojanaSetu AI 🇮🇳

Hi, I'm Vijay, a B.Tech student. I built this project for the **AI For All** hackathon by Tech4hack.

**Live demo:** https://yojana-ai.serverpod.space/app/

![YojanaSetu AI](screenshot.png)

## Why I made this
There are many government schemes in India, but the information is often hard to understand. A lot of people don't know what a scheme is for or which documents they need. I wanted something where you can just ask in your own language and get a simple answer.

## What it does
- Ask questions in Hindi, English or Hinglish
- Example question buttons to get started quickly
- Gives an easy-to-read answer using Google Gemini

## Tech stack
- **Flutter** for the web app
- **Serverpod (Dart)** for the backend
- **Google Gemini API** for answers
- **Serverpod Cloud** for deployment

## How it works
Flutter app → Serverpod `ask` endpoint → Gemini API → answer on screen

The API key stays on the server, so it is never part of the app or this repo.

## Challenges I faced
- Gemini sometimes returned "overloaded" errors, so I added a fallback model.
- The app has a request timeout, so I had to keep the Gemini calls short.
- Setting up the API key on the cloud was different from my local setup.

## Run it locally
1. Add `geminiApiKey` under `development:` in `yojana_ai_server/config/passwords.yaml`
2. Start the server: `cd yojana_ai_server` and `dart bin/main.dart`
3. Start the app: `cd yojana_ai_flutter` and `flutter run -d chrome`

## What I want to add next
- Voice input
- More regional languages
- Links to official scheme websites

> Note: AI answers can be wrong. Please confirm details on the official government website.
