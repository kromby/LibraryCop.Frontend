# LibraryCop Flutter Front-End

![Bókasapp logo](assets/logo.png)

A Flutter front-end for the app Bókasapp. The back-end is located in another repository.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Prerequisites

- [Firebase CLI](https://firebase.google.com/docs/cli)

## Configuration
For local config PROD.env must be created in the root.

The following key/value pairs are required.
- API_PATH (string) - path to Azure function
- API_CODE (string) - only required for production
- QR_SCANNER (boolean) - enable or disable, if disabled a default book will be shown

Example for local config
```
API_PATH=http://localhost:7251
API_CODE=

QR_SCANNER=true

# Firebase
FIREBASE_API_KEY_WEB=asdf
FIREBASE_API_KEY_ANDROID=asdf
FIREBASE_API_KEY_IOS=asdf
FIREBASE_APP_ID=1:asdf
FIREBASE_MSG_SENDER_ID=adsf
FIREBASE_PROJECT_ID=asdf
FIREBASE_MEASUREMENT_ID=G-asdf
```

## Firebase
Running the following command should create required files for Firebase connection.
```
flutterfire configure
```
When asked about overriding _firebase_options_ select NO as the file has been configured to use PROD.env.