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

## Configuration
For local config two files must be create LOCAL.env and PROD.env.

They need to contain the following key/value pairs.
- API_PATH (string) - path to Azure function
- API_CODE (string) - only required in PROD.env
- QR_SCANNER (boolean) - enable or disable, if disabled a default book will be shown

Example for LOCAL.env
```
API_PATH="http://localhost:5358"
API_CODE=""

QR_SCANNER=true
```