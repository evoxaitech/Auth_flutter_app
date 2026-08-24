# Authentication UI — Flutter

A complete Flutter (Dart) implementation of the authentication flow:

- **Login** — Welcome Back screen with email/password, forgot password link,
  social sign-in (Google, Apple, Facebook), and a link to Register.
- **Register** — Create Your Account screen with full name, phone number
  (with country code picker), email, password, and terms text.
- **Forgot Password** — Email entry to trigger an OTP.
- **Enter Verification Code** — 4-digit OTP entry with resend option.
- **Create New Password** — New password + confirm password.
- **Success Dialog** — "Password Reset Successfully!" confirmation with a
  Login Now button that returns to the Login screen.

All screens share the same green (`#108244`) design system, rounded inputs,
and typography, matching the provided mockups.

## Project structure

```
lib/
  main.dart                        # App entry point
  theme/
    app_theme.dart                 # Colors + ThemeData
  widgets/
    custom_text_field.dart         # Labeled input field
    primary_button.dart            # Full-width green button
    social_login_row.dart          # Google / Apple / Facebook row
  screens/
    login_screen.dart
    register_screen.dart
    forgot_password_screen.dart
    verify_code_screen.dart
    create_new_password_screen.dart
```

## Getting started

1. Install [Flutter](https://docs.flutter.dev/get-started/install) (3.x+).
2. From the project root, fetch dependencies:

   ```bash
   flutter pub get
   ```

3. Run on a connected device / simulator:

   ```bash
   flutter run
   ```

## Dependencies

- [`pin_code_fields`](https://pub.dev/packages/pin_code_fields) — OTP input boxes.
- [`intl_phone_field`](https://pub.dev/packages/intl_phone_field) — phone number field with country code picker.

## Notes

- All buttons are disabled (greyed out) until their form fields are filled,
  matching the mockup's enabled/disabled button states.
- Navigation is handled with standard `Navigator.push` / `MaterialPageRoute` —
  swap in `go_router` or another router if the rest of the app uses one.
- Authentication calls (`_handleSignIn`, `_handleSignUp`, etc.) are stubbed
  with `TODO` comments — wire these up to your backend/auth provider.
