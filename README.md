# Flutter Auth App

A complete authentication flow built in Flutter: a clean, reusable set of screens that can be dropped into any app before connecting it to a backend.

## Screens

- Login with email and password
- Register with phone number input and country code picker
- Forgot password
- Verify code with a one-time PIN input
- Create new password
- Social login buttons for Google, Apple and Facebook

## Tech stack

- Flutter and Dart
- pin_code_fields for the verification code input
- intl_phone_field for international phone numbers
- Shared theme plus reusable widgets (text field, primary button, social login row)

## Run locally

```bash
cd auth_app
flutter pub get
flutter run
```

This project is the user interface only. Sign-in logic and a backend can be connected through the button callbacks.

## Project structure

```text
auth_app/lib/
  screens/   login, register, forgot password, verify code, create new password
  theme/     app theme
  widgets/   custom text field, primary button, social login row
```
