# EduPlay

**EduPlay** is a gamified educational application built with Flutter, Firebase, and Google Gemini AI. It is designed to help children learn through interactive games such as jumbled sentence construction, pronunciation practice, matching exercises, and more.

The application is built for both underprivileged and general users. It supports offline usage and is optimized for low-end devices.

---

## Features

- Jumbled sentence game
- Pronunciation learning with AI support
- Matching and memory games
- Region and age-based personalized story generation using Gemini AI
- Offline support for uninterrupted learning
- Kiosk-compatible design for public installations

---

## Target Users

- Underprivileged children with limited access to quality education
- General users who want engaging, game-based learning

---

## Monetization Model

- Free access for underprivileged users
- Paid premium features for general users
- Revenue from premium features is used to support the infrastructure and provide free access to disadvantaged communities

---

## Technology Stack

- **Flutter** – Cross-platform app development
- **Firebase** – Authentication, Firestore, offline data sync
- **Gemini AI** – Story and content generation

---

## Screenshots

| Sign in                  | Sign up                  | Home                  |
|---------------------------|---------------------------|---------------------------|
| ![screenshot1](screenshots/signin.png) | ![screenshot2](screenshots/signup.png) | ![screenshot3](screenshots/home.png) |

| Jumbled words                  | Memory game                  | Visual Echo                  |
|---------------------------|---------------------------|---------------------------|
| ![screenshot4](screenshots/jumbled.png) | ![screenshot5](screenshots/memory.png) | ![screenshot6](screenshots/speech.png) |

| Story                  | Choose                  | Coin quest                  |
|---------------------------|---------------------------|---------------------------|
| ![screenshot7](screenshots/story.png) | ![screenshot8](screenshots/choose.png) | ![screenshot9](screenshots/coin.png) |



---

## Setup Instructions

1. **Clone the repository**

   ```
   git clone https://github.com/kulothunganug/Team-Spectrum
   cd Team-Spectrum
   ```

2. **Install dependencies**

   ```
   flutter pub get
   ```

3. **Configure Firebase and Gemini API**

   Follow Firebase setup instructions for Android and iOS. Make sure Firestore and Auth are configured.
   
  Get Gemini API Key from [here](https://aistudio.google.com/app/apikey) and put it in `.env` as `GENAI_KEY={key}`

4. **Run the app**

   ```
   flutter run
   ```
