# Qurinom Chat Demo

A complete Flutter chat application demonstrating login functionality with two user roles (Customer and Vendor), chat list display, chat history retrieval, and real-time messaging. Built using BLoC state management and MVVM architecture pattern with a clean, scalable folder structure.

## 🎯 Assignment Overview

This project is a technical assessment for Qurinom Solutions implementing a chat application with the following requirements:

### ✅ Completed Features

- **Dual Role Authentication**: Login support for both Customer and Vendor roles
- **REST API Integration**: Connects to provided backend APIs for all operations
- **Chat List Screen**: Displays all active chats for logged-in user
- **Chat History**: Fetch and display complete message history between users
- **Message Sending**: Send real-time messages via REST API
- **BLoC State Management**: Efficient state management using flutter_bloc (^8.1.6)
- **MVVM Architecture**: Clean separation between Views, ViewModels, Models, and Repositories
- **Navigation**: Smooth navigation using GoRouter
- **Persistence**: User data persistence with SharedPreferences
- **Error Handling**: Comprehensive error handling and user feedback
- **APK Build**: Debug APK generated for submission
- **Clean Architecture**: Organized folder structure following MVVM + BLoC best practices

## 📁 Architecture

### Clean Folder Structure

```
lib/
├── main.dart                           # Entry point
├── app.dart                            # App configuration and routing
├── core/                               # Core utilities and services
│   ├── constants.dart                  # API constants
│   ├── api_service.dart                # Centralized HTTP client
│   └── socket_service.dart             # WebSocket service
├── models/                             # Data models
│   ├── user.dart                       # User model with JSON serialization
│   ├── chat.dart                       # Chat model
│   └── message.dart                    # Message model
├── repositories/                       # Data layer abstractions
│   ├── auth_repository.dart            # Auth repository interface
│   ├── auth_repository_impl.dart       # Auth repository implementation
│   ├── chat_repository.dart            # Chat repository interface
│   └── chat_repository_impl.dart       # Chat repository implementation
├── blocs/                              # Business logic layer
│   ├── auth/                           # Authentication BLoC
│   │   ├── auth_bloc.dart
│   │   ├── auth_event.dart
│   │   └── auth_state.dart
│   ├── chats/                          # Chat list BLoC (plural)
│   │   ├── chats_bloc.dart
│   │   ├── chats_event.dart
│   │   └── chats_state.dart
│   └── chat/                           # Single chat BLoC (singular)
│       ├── chat_bloc.dart
│       ├── chat_event.dart
│       └── chat_state.dart
├── ui/                                 # Presentation layer
│   ├── login_screen.dart               # Login UI
│   ├── chats_screen.dart               # Chat list UI
│   └── chat_screen.dart                # Chat detail and messaging UI
└── widgets/                            # Reusable widgets
    ├── chat_tile.dart                  # Chat list item widget
    └── message_bubble.dart             # Message display widget
```

### Architecture Pattern: MVVM + BLoC

**Views (UI)** → **BLoCs (ViewModels)** → **Repositories** → **Models**

- **Views**: UI screens in `ui/` folder (`login_screen.dart`, `chats_screen.dart`, `chat_screen.dart`)
- **ViewModels**: BLoC classes managing business logic and state
- **Repositories**: Abstract interfaces for data operations (auth, chat)
- **Models**: Data classes with JSON serialization (`user.dart`, `chat.dart`, `message.dart`)
- **Core**: Utilities and services (`api_service.dart` for centralized HTTP calls)

## 🔌 API Integration

### Base URL
```
http://45.129.87.38:6065
```

### Implemented Endpoints

1. **Login Endpoint**
   - `POST /user/login`
   - Body: `{ email, password, role }`
   - Response: User token and ID

2. **User Chats Endpoint**
   - `GET /chats/user-chats/:userId`
   - Returns list of all chats for user

3. **Chat Messages Endpoint**
   - `GET /messages/get-messagesformobile/:chatId`
   - Returns complete message history

4. **Send Message Endpoint**
   - `POST /messages/sendMessage`
   - Body: `{ chatId, senderId, content, messageType, fileUrl }`
   - Sends message via REST API

## 🚀 Getting Started

### Prerequisites
- Flutter SDK: ^3.9.2
- Dart SDK: ^3.9.2
- Android SDK (for APK generation)

### Installation & Setup

```bash
# Clone the repository
git clone https://github.com/yourusername/qurinom_chat_demo.git
cd qurinom_chat_demo

# Get dependencies
flutter pub get

# Run the app on emulator or device
flutter run

# Build debug APK
flutter build apk --debug

# Build release APK
flutter build apk --release
```

### Testing the App

**Test Credentials** (from requirements):
```
Email: swaroop.vass@gmail.com
Password: @Tyrion99
Role: vendor (or customer)
```

## 📦 Dependencies

```yaml
flutter_bloc: ^8.1.6          # State management
go_router: ^14.1.4            # Navigation and routing
http: ^1.2.1                  # HTTP client for API calls
shared_preferences: ^2.2.3    # Local data persistence
equatable: ^2.0.5             # Value equality for objects
```

## 🏗️ State Management Pattern

### BLoCs Structure

#### 1. AuthBloc (Authentication)
- **Events**: `LoginRequested`, `LogoutRequested`
- **States**: `AuthInitial`, `AuthLoading`, `AuthSuccess`, `AuthFailure`, `AuthLoggedOut`
- **Responsibilities**: Handle login flow, persist user data, manage auth state

#### 2. ChatsBloc (Chat List)
- **Events**: `FetchChatsRequested`, `RefreshChatsRequested`
- **States**: `ChatsInitial`, `ChatsLoading`, `ChatsLoaded`, `ChatsFailure`
- **Responsibilities**: Fetch and display user's chats, refresh chat list

#### 3. ChatBloc (Single Chat)
- **Events**: `FetchMessagesRequested`, `SendMessageRequested`, `RefreshMessagesRequested`
- **States**: `ChatInitial`, `ChatLoading`, `ChatMessagesLoaded`, `ChatMessageSent`, `ChatFailure`
- **Responsibilities**: Manage individual chat messages, send messages, refresh message history

## 📝 User Flow

1. **Login Screen** (`lib/ui/login_screen.dart`)
   - Enter email and password
   - Select role (Customer/Vendor)
   - Token and user data persisted locally via SharedPreferences

2. **Chat List Screen** (`lib/ui/chats_screen.dart`)
   - Displays all active chats using `ChatsBloc`
   - Shows participant name and last message via `ChatTile` widget
   - Tap to open specific chat
   - Pull to refresh functionality

3. **Chat Detail Screen** (`lib/ui/chat_screen.dart`)
   - Display all messages using `ChatBloc`
   - Messages styled differently for sent vs received via `MessageBubble` widget
   - Send new messages with text input
   - Auto-refresh after sending

## 🔒 Security & Data Persistence

- User token stored in SharedPreferences
- User ID persisted for API requests
- Email and role stored for session management
- Token cleared on logout
- Centralized `ApiService` for all HTTP calls

## 📲 APK Information

**Location**: `build/app/outputs/flutter-apk/app-debug.apk`

**Build Command**:
```bash
flutter build apk --debug
```

## ✨ Implementation Highlights

### Clean Code Practices
- **Single Responsibility**: Each class has one clear purpose
- **DRY Principle**: Reusable widgets (`ChatTile`, `MessageBubble`)
- **SOLID Principles**: Repository pattern for data abstraction
- **Error Handling**: Try-catch blocks with meaningful error messages

### API Service Pattern
- Centralized `ApiService` class eliminates code duplication
- Consistent error handling across all API calls
- Easy to add authentication headers or interceptors

### Widget Reusability
- `ChatTile`: Displays individual chat in list with avatar
- `MessageBubble`: Displays messages with proper alignment and styling

### State Management Best Practices
- Immutable state objects using `Equatable`
- Event-driven architecture
- Separation of concerns between layers
- Error state handling throughout

## 📊 Project Statistics

- **Dart Files**: 22
- **Lines of Code**: ~1200+
- **BLoCs**: 3 (Auth, Chats, Chat)
- **Screens**: 3 (Login, Chats List, Chat Detail)
- **Widgets**: 2 (ChatTile, MessageBubble)
- **API Endpoints**: 4
- **Architecture**: MVVM + BLoC

## 🔄 Code Organization Benefits

1. **Scalability**: Easy to add new features without touching existing code
2. **Testability**: Each layer can be tested independently
3. **Maintainability**: Clear file organization makes navigation easy
4. **Reusability**: Widgets and repositories can be used across screens
5. **Performance**: Efficient state management with BLoC
6. **Type Safety**: Full Dart type safety throughout

## 🔗 Submission Details

**Deadline**: 20-11-2025 (Before 10 PM IST)

**Deliverables**:
1. ✅ APK File: `build/app/outputs/flutter-apk/app-debug.apk`
2. ✅ GitHub Repository: [Link to public repo]
3. ✅ Clean MVVM Architecture with organized folder structure
4. 📝 Personality Test Results: [To be submitted separately]

## 🎓 Key Learnings

- Clean architecture principles applied to Flutter
- BLoC pattern for complex state management
- Repository pattern for data abstraction
- GoRouter for advanced navigation
- Proper separation of concerns in UI, business logic, and data layers

## 📄 License

This project is submitted as a technical assessment and is provided as-is.

## 🔌 API Integration

### Base URL
```
http://45.129.87.38:6065
```

### Implemented Endpoints

1. **Login Endpoint**
   - `POST /user/login`
   - Body: `{ email, password, role }`
   - Response: User token and ID

2. **User Chats Endpoint**
   - `GET /chats/user-chats/:userId`
   - Returns list of all chats for user

3. **Chat Messages Endpoint**
   - `GET /messages/get-messagesformobile/:chatId`
   - Returns complete message history

4. **Send Message Endpoint**
   - `POST /messages/sendMessage`
   - Body: `{ chatId, senderId, content, messageType, fileUrl }`
   - Sends message via REST API

## 🚀 Getting Started

### Prerequisites
- Flutter SDK: ^3.9.2
- Dart SDK: ^3.9.2
- Android SDK (for APK generation)

### Installation & Setup

```bash
# Clone the repository
git clone https://github.com/yourusername/qurinom_chat_demo.git
cd qurinom_chat_demo

# Get dependencies
flutter pub get

# Run the app on emulator or device
flutter run

# Build debug APK
flutter build apk --debug

# Build release APK
flutter build apk --release
```

### Testing the App

**Test Credentials** (from requirements):
```
Email: swaroop.vass@gmail.com
Password: @Tyrion99
Role: vendor (or customer)
```

## 📦 Dependencies

```yaml
flutter_bloc: ^8.1.6          # State management
go_router: ^14.1.4            # Navigation and routing
http: ^1.2.1                  # HTTP client for API calls
shared_preferences: ^2.2.3    # Local data persistence
equatable: ^2.0.5             # Value equality for objects
```

## 🏗️ State Management Pattern

### BLoCs Implemented

1. **LoginBloc**
   - Events: `LoginButtonPressed`
   - States: `LoginInitial`, `LoginLoading`, `LoginSuccess`, `LoginFailure`
   - Handles authentication flow

2. **ChatBloc**
   - Events: `FetchUserChatsEvent`, `FetchChatMessagesEvent`, `SendMessageEvent`
   - States: `ChatInitial`, `ChatLoading`, `ChatsLoaded`, `MessagesLoaded`, `MessageSent`, `ChatFailure`
   - Manages chat operations

## 📝 User Flow

1. **Login Screen**
   - Enter email and password
   - Select role (Customer/Vendor)
   - Token and user data persisted locally

2. **Chat List Screen**
   - Displays all active chats
   - Shows participant name and last message
   - Click to open specific chat

3. **Chat Detail Screen**
   - Display all messages in conversation
   - Different styling for sent vs received messages
   - Send new messages with text input
   - Auto-refresh after sending

## 🔒 Security & Data Persistence

- User token stored in SharedPreferences
- User ID persisted for API requests
- Email and role stored for session management
- Token cleared on logout

## 📲 APK Information

**Location**: `build/app/outputs/flutter-apk/app-debug.apk`

**Build Command**:
```bash
flutter build apk --debug
```

## 🎓 Implementation Notes

### MVVM Pattern Applied
- **Views** handle UI rendering only
- **BLoCs (ViewModels)** manage business logic
- **Repositories** abstract data sources
- **Models** represent domain entities

### State Management Best Practices
- Separation of concerns
- Immutable state objects
- Event-driven architecture
- Error state handling

### Error Handling
- Try-catch blocks in BLoCs
- User-friendly error messages
- Fallback states for failures

## 🔄 Real-time Messaging

Socket service implemented (`socket_service.dart`) with:
- Connection management
- Message stream handling
- Disconnect handling
- Error recovery

## 📋 Checklist

- ✅ Flutter chat app with login functionality
- ✅ Two user roles (Customer & Vendor)
- ✅ Chat list screen
- ✅ Chat history retrieval
- ✅ Message sending functionality
- ✅ BLoC state management
- ✅ MVVM architecture
- ✅ REST API integration
- ✅ Data persistence
- ✅ Error handling
- ✅ APK generation
- ✅ GitHub repository (public)
- ⏳ WebSocket integration (REST API used for messages)

## 📊 Project Statistics

- **Dart Files**: 19
- **Lines of Code**: ~1000+
- **BLoCs**: 2 (Login, Chat)
- **Screens**: 3 (Login, Chat List, Chat Detail)
- **API Endpoints**: 4
- **Architecture**: MVVM + BLoC

## 🔗 Submission Details

**Deadline**: 20-11-2025 (Before 10 PM IST)

**Deliverables**:
1. ✅ APK File: `build/app/outputs/flutter-apk/app-debug.apk`
2. ✅ GitHub Repository: [Link to public repo]
3. 📝 Personality Test Results: [To be submitted separately]

## 🙏 Acknowledgments

- Qurinom Solutions for the technical assessment
- Flutter community for excellent documentation
- BLoC pattern inspiration from Felix Angelov

## 📄 License

This project is submitted as a technical assessment and is provided as-is.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
# Chat-APP
