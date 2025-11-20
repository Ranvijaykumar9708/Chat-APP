# Login Troubleshooting Guide

## ✅ Fixed Issues

### 1. **Old home_screen.dart File**
- **Problem**: Duplicate, commented-out file causing import conflicts
- **Solution**: ✅ Removed completely

### 2. **API Response Parsing**
- **Problem**: Code expected `response['user']` but API might return different format
- **Solution**: ✅ Updated to handle both `response['user']` and direct response formats

### 3. **Error Handling**
- **Problem**: Generic error messages not helpful for debugging
- **Solution**: ✅ Added specific error handling with ApiException catching

## 🔧 Testing the Login

### Test Credentials (from assignment)
```
Email: swaroop.vass@gmail.com
Password: @Tyrion99
Role: vendor (or customer)
```

### Expected Login Flow
1. Enter email and password
2. Select Customer or Vendor role
3. Tap "Login" button
4. Loading spinner appears
5. Success → Navigate to Chats screen
6. Failure → Error message displayed (check details)

## 🐛 Debugging Login Issues

### If Login Still Fails:

#### 1. **Check API Endpoint**
```
POST http://45.129.87.38:6065/user/login
Body: {
  "email": "swaroop.vass@gmail.com",
  "password": "@Tyrion99",
  "role": "vendor"
}
```

#### 2. **Check Network Connection**
- Ensure device/emulator has internet access
- Try a simple HTTP GET first to verify API is reachable

#### 3. **Check Response Format**
- Look at error message in app
- API might return different JSON structure
- Check `AuthRepositoryImpl.login()` parsing logic

#### 4. **Common Error Messages**

| Error | Cause | Solution |
|-------|-------|----------|
| "Failed with status 401" | Invalid credentials | Check email/password |
| "Failed with status 404" | API endpoint not found | Verify endpoint URL |
| "Failed with status 500" | Server error | Check API server status |
| "Socket connection failed" | Network issue | Check internet connection |
| "Invalid user response" | Empty ID or token | API response format issue |

### If Debugging:

1. **Enable verbose logging** in `lib/core/api_service.dart`:
```dart
print('Request: POST $url');
print('Body: ${jsonEncode(body)}');
print('Response: ${response.body}');
```

2. **Check SharedPreferences** after login:
- User ID, token, email, and role should be saved
- Located in: `AuthRepositoryImpl.login()`

3. **Verify AuthBloc receives correct data**:
- Check `_onLoginRequested()` in `lib/blocs/auth/auth_bloc.dart`
- Ensure AuthSuccess is emitted with valid User object

## ✨ Login Success Indicators

When login works correctly:
- ✅ No error snackbar
- ✅ Smooth navigation to `/chats` route
- ✅ User data persisted in SharedPreferences
- ✅ ChatsScreen loads and fetches user's chats

## 📱 Next Steps After Login

After successful login, the app should:
1. Navigate to ChatsScreen
2. Fetch list of chats for the user via GET `/chats/user-chats/:userId`
3. Display chat list with participants and last messages
4. Allow tapping a chat to view chat detail

## 🔗 Related Files

- **Login Screen**: `lib/ui/login_screen.dart`
- **Auth BLoC**: `lib/blocs/auth/auth_bloc.dart`
- **Auth Repository**: `lib/repositories/auth_repository_impl.dart`
- **API Service**: `lib/core/api_service.dart`
- **User Model**: `lib/models/user.dart`
- **Routing**: `lib/app.dart`

## 💡 Quick Fixes to Try

1. **Flutter Clean**:
```bash
flutter clean
flutter pub get
flutter run
```

2. **Rebuild APK**:
```bash
flutter build apk --debug
```

3. **Check API Connectivity**:
```bash
# Test API endpoint
curl -X POST http://45.129.87.38:6065/user/login \
  -H "Content-Type: application/json" \
  -d '{"email":"swaroop.vass@gmail.com","password":"@Tyrion99","role":"vendor"}'
```

4. **Verify Imports** in `lib/app.dart`:
- Ensure AuthBloc, ChatsBloc are imported
- Verify routes are correctly configured
- Check repository implementations are provided

---

**Status**: 🟢 Login fixes applied and APK rebuilt successfully
