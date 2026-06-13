# PipTales - Interactive Kids Story & Quiz App

A highly optimized, single-screen interactive Flutter application designed for children. The app features an event-driven user flow that seamlessly transitions from an immersive automated story narration into a dynamic quiz, utilizing robust state management and lightweight custom animations.

## 🚀 Key Architectural Features

### 1. State Management (BLoC/Cubit)
- Built using `flutter_bloc` to achieve a clean separation of concerns between business logic and UI layer.
- Utilizes `Equatable` for immutable state comparison, preventing redundant widget rebuilds and optimizing memory consumption.

### 2. Event-Driven UI Transitions
- Implements an automated state machine (`StoryQuizCubit`).
- The transition from **Storytelling State** to **Quiz State** is fully automated by binding the UI transition directly to the Text-to-Speech completion handler (`setCompletionHandler`). This removes the need for manual navigation or redundant user clicks.

### 3. Data-Driven Dynamic UI
- Completely powered by a local JSON payload (`assets/data/quiz.json`).
- The quiz view is completely generic; options are generated dynamically at runtime using a flexible `Wrap` layout to fluidly adapt to 3, 4, or more options without causing UI overflow.

### 4. Low-Memory & Performance Optimization (Tailored for 3GB RAM Constraints)
- Engineered specifically to remain highly performant on low-end devices.
- Replaced heavy external video/animation packages with lightweight, native Flutter framework animations (`AnimatedSwitcher`, `TweenAnimationBuilder`, and `Transform.translate`).
- Strictly prevents memory leaks by lifecycle-managing the Text-to-Speech instance, ensuring `_flutterTts.stop()` is executed within the Cubit's `close()` lifecycle hook.

### 5. Polished Micro-Interactions (UX)
- **Idle State:** A floating 3D-like robot avatar header that breathes/floats smoothly using an infinite animation controller.
- **Incorrect State:** Implements a rapid horizontal shake animation (`sin` wave transformation) alongside haptic feedback to gently inform the child to try again.
- **Success State:** Triggers an elastic pop-up scale animation showcasing the correct answer explanation.

---

## 🛠️ Tech Stack & Dependencies

- **Framework:** Flutter (Dart)
- **State Management:** `flutter_bloc`
- **Model Mapping:** `equatable`
- **Audio Engine:** `flutter_tts`
- **Typography:** `google_fonts` (Nunito & Baloo 2)

---

## 💻 Installation & Setup

1. **Clone the repository:**
   ```bash
   git clone <your-repository-url>