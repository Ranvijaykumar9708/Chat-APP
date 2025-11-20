# Qurinom Chat Demo

A Flutter chat application demonstrating login functionality with two user roles (Customer and Vendor), chat list, chat history, and real-time messaging using BLoC state management and MVVM architecture.

## Features

- **Dual Role Login**: Support for both Customer and Vendor login
- **Chat List**: Display all active chats for a user
- **Chat History**: Fetch and display chat messages between two users
- **Real-time Messaging**: Send messages using REST API with socket support for real-time updates
- **Bloc State Management**: Efficient state management using flutter_bloc
- **MVVM Architecture**: Clean separation of concerns with ViewModels

## Project Structure

```
lib/
├── main.dart                 # Entry point
├── app.dart                  # App configuration and routing
├── constants.dart            # API constants
│
├── auth/
│   ├── login_screen.dart     # Login UI
│   ├── login_bloc.dart       # Authentication BLoC
│   ├── login_event.dart      # Login events
│   ├── login_state.dart      # Login states
│   ├── auth_repository.dart  # Auth repository interface
│   └── auth_repository_impl.dart  # Auth repository implementation
│
├── models/
│   ├── user.dart             # User model
│   ├── login_response_model.dart  # Login response
│   ├── chat_model.dart       # Chat model
│   └── message_model.dart    # Message model
│
├── chat/
│   ├── home_screen.dart      # Chat list UI
│   ├── chat_detail_screen.dart   # Chat detail UI
│   ├── chat_bloc.dart        # Chat BLoC
│   ├── chat_event.dart       # Chat events
│   ├── chat_state.dart       # Chat states
│   ├── chat_repository.dart  # Chat repository interface
│   └── chat_repository_impl.dart # Chat repository implementation
│
└── services/
    └── socket_service.dart   # WebSocket service for real-time messaging
```

## API Endpoints

### Base URL
```
http://45.129.87.38:6065
```

### Endpoints Used

1. **Login**
   - `POST /user/login`
   - Body: `{ email, password, role }`

2. **Get User Chats**
   - `GET /chats/user-chats/:userId`

3. **Get Chat Messages**
   - `GET /messages/get-messagesformobile/:chatId`

4. **Send Message**
   - `POST /messages/sendMessage`
   - Body: `{ chatId, senderId, content, messageType, fileUrl }`

## Getting Started

### Prerequisites
- Flutter SDK: ^3.9.2
- Dart SDK: ^3.9.2

### Installation

1. Clone the repository
```bash
git clone https://github.com/yourusername/qurinom_chat_demo.git
cd qurinom_chat_demo
```

2. Get dependencies
```bash
flutter pub get
```

3. Run the app
```bash
flutter run
```

### Build APK

For debug build:
```bash
flutter build apk --debug
```

For release build:
```bash
flutter build apk --release
```

The APK will be generated in `build/app/outputs/flutter-apk/`

## Dependencies

- **flutter_bloc** (^8.1.6): State management
- **go_router** (^14.1.4): Navigation and routing
- **http** (^1.2.1): HTTP client for API calls
- **shared_preferences** (^2.2.3): Local data persistence
- **equatable** (^2.0.5): Value equality

## State Management Architecture

### BLoC Pattern
- **LoginBloc**: Manages authentication state
- **ChatBloc**: Manages chat and messaging state

### States
- Initial: Initial state
- Loading: While fetching data
- Success: Data loaded successfully
- Failure: Error occurred

## MVVM Pattern

- **Views**: Flutter UI widgets (`login_screen.dart`, `home_screen.dart`, `chat_detail_screen.dart`)
- **ViewModels**: BLoC classes manage view logic and state
- **Models**: Data models (`User`, `Chat`, `Message`)
- **Repositories**: Abstract interfaces for data operations

## Features Implemented

✅ Login with email, password, and role selection
✅ Token persistence using SharedPreferences
✅ Chat list display
✅ Chat message history retrieval
✅ Send messages in real-time
✅ BLoC state management
✅ MVVM architecture
✅ Error handling and user feedback
✅ Navigation with GoRouter

## TODO / Future Enhancements

- [ ] Complete WebSocket integration for real-time messaging
- [ ] User profile screen
- [ ] Image/file sharing
- [ ] Message search and filtering
- [ ] Typing indicators
- [ ] Read receipts
- [ ] User online status
- [ ] Push notifications

## Notes

- User data (token, ID) is stored locally using SharedPreferences
- All API calls include proper error handling and user feedback
- The app uses Material Design 3 with Deep Purple as the primary color

## Submission Details

**Deadline**: 20-11-2025 (Before 10 PM IST)

**Deliverables**:
1. APK File: `build/app/outputs/flutter-apk/app-debug.apk`
2. GitHub Repository: Public repository with complete source code
3. Personality Test Results: To be submitted separately

## License

MIT License

## Author

Developed as a technical assessment for Qurinom Solutions
