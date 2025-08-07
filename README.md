# 📚 Book List Feature – MVVM with Swift Concurrency

## ⏱ A Note to the Reviewer

This project was completed within a 2-hour time constraint. To meet the core requirements efficiently, I used LLMs to assist with boilerplate code and accelerate development, ensuring a functional solution that meets the minimum expectations.

You’ll find comments throughout the code explaining certain implementation decisions made due to time constraints.

This submission represents a foundational solution. I welcome the opportunity to discuss, pair program, refactor, and evolve this further if selected for the next stage.

---

## 🧭 Overview

The core of this feature is the `BookListViewModel`, an `ObservableObject` for SwiftUI. It manages:

- UI state
- Async book fetching
- Offline caching of books and images

The architecture emphasizes **testability**, **decoupling**, and **resilience to network failures**.

---

## ✨ Features

- ✅ **Async Data Fetching** – Uses `async/await` for network calls.
- ✅ **UI State Management** – Uses a `ViewState` enum to clearly drive the UI.
- ✅ **Offline Caching**
  - Caches book data for network fallbacks.
  - Caches cover images to avoid re-fetching and improve scrolling.
- ✅ **Decoupled & Testable** – Built with dependency injection and protocol abstractions.

---

## 🧱 Architecture

### MVVM + Swift Concurrency

- **Model-View-ViewModel**: `BookListViewModel` separates UI from business logic.
- **Dependency Injection**: All dependencies are injected.
- **Protocol-Oriented**: Uses protocols like `BookFetching`, `BookCaching`, `ImageFetching` and `ImageCaching` for clean abstraction and testability.
- **@MainActor & async/await**: Guarantees thread-safe UI updates.
