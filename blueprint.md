# Calmo App Blueprint

## Overview

Calmo is a gentle mental-health check-in app. It is designed to be a safe, anonymous, and non-judgmental space for users to reflect on their emotional state. The app prioritizes user privacy and emotional safety, offering support without being a replacement for professional therapy.

## Core Values

- **Anonymous-first:** No personal identifiers like email, phone number, or name are required.
- **No medical language:** The app avoids clinical or diagnostic terms.
- **No diagnosis:** Calmo does not attempt to diagnose any condition.
- **No streak shame:** While encouraging consistency, the app does not penalize users for missing check-ins.
- **No leaderboards or social comparison:** The focus is on individual well-being, not competition.
- **No forced journaling:** Journaling is an optional feature to reduce pressure.
- **No dark themes:** The UI maintains a light and calming aesthetic.
- **No harsh reds (except for emergencies):** Colors are chosen to be soft and non-alarming.
- **Calm, soft, non-judgmental tone:** All text and interactions are designed to be gentle and supportive.

## Tech Stack

- **Platform:** Flutter (mobile-first, with PWA-readiness in mind).
- **Backend Services:**
    - **Firebase Authentication:** Anonymous authentication only.
    - **Cloud Firestore:** Primary database for storing user data and reflections.
    - **Cloud Functions:** For backend processing, including AI integration and risk assessment (not handled by the frontend).
    - **Gemini via Genkit:** For generating AI responses (consumed by the frontend from Firestore).
    - **Firebase Hosting:** For future web deployment.

## Authentication Flow

1.  **Anonymous Authentication:** The app uses `FirebaseAuth.signInAnonymously()` to create a user session without requiring any personal information.
2.  **Agreement Gate:** Before using the app, users must agree to a set of principles that emphasize the app's supportive, non-therapeutic nature.
3.  **Firestore User Document:** Upon first entry, a document is created in Firestore at `users/{uid}` to store essential, non-identifying information like the agreement acceptance timestamp and user settings.

## User Flow

1.  **Welcome & Trust Screen:** A welcoming screen that establishes trust and obtains user consent for the app's principles.
2.  **Mood Check-in:** A simple, low-friction way for users to select their current mood from a set of options.
3.  **Emotion Naming (Optional):** An optional step to help users identify and name their emotions using a set of predefined and custom chips.
4.  **Guided Journaling (Optional):** To ease into journaling, the app offers gentle prompts. Users can choose to write, skip, or perform a quick check-in.
5.  **Reflection Save:** The user's reflection is saved to Firestore. The frontend is only responsible for writing the reflection data; all AI processing and risk assessment are handled by the backend.
6.  **AI Response Screen:** The app displays AI-generated responses from Firestore, with different UI presentations based on the risk level determined by the backend. For high-risk situations, the app immediately shows crisis resources instead of an AI message.
7.  **Home Dashboard:** A gentle return point for the user, showing a greeting and a summary of recent check-ins without pressure or shame.
8.  **Support & Resources Screen:** A screen that provides resources tailored to the user's emotional state, categorized by risk level.

## Design Rules

- **Primary CTA:** `#8D9CF2`
- **Secondary CTA:** `#A7B2F2`
- **Background:** `#BBC8F2` (with very low opacity)
- **Calm / Safe:** `#9FC053`
- **SOS Accent:** `#EED049`

The app will not have a dark theme, and bright red will only be used for emergency situations. The user interface is designed to be low-contrast and calming.
