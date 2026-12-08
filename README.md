# FoodExpress – Restaurant Food Ordering System

## Project Overview

FoodExpress is a Flutter-based mobile food ordering application developed for the Mobile Application Development coursework (CI6330). It allows customers to browse food products, manage shopping carts, place orders and track order statuses.

## Technologies Used

- Flutter and Dart
- Firebase Authentication
- Cloud Firestore
- Provider State Management
- Android Studio
- Git and GitHub

## Main Features

- Customer registration and login
- Automatic authentication session restoration
- Food browsing, searching and category filtering
- Food details and quantity selection
- Shopping cart management
- Cash on Delivery checkout
- Order history and status tracking
- Order cancellation and deletion
- Customer profile management
- Offline access to previously cached food data
- Firebase security rules
- User-friendly error handling

## CRUD Operations

| Operation | Implementation |
|---|---|
| Create | Customer registration and order placement |
| Read | Food products, customer profiles and order history |
| Update | Profile editing and order cancellation |
| Delete | Deletion of cancelled orders |

## Offline Functionality

Previously authenticated customers can browse cached food
products, view local food images and manage their shopping
cart without an internet connection.

Order confirmation, cancellation and deletion require
an internet connection. Cart contents are not persisted
across application restarts.

## Installation

1. Clone this repository.
2. Open the project in Android Studio.
3. Run `flutter pub get`.
4. Configure Firebase if using a different backend project.
5. Connect an Android device or emulator.
6. Run `flutter run`.

## Security

Firebase Authentication and Cloud Firestore security rules
restrict customer access to their own profiles and orders.
Food modification is restricted from customer applications.

Server-side price validation is a future improvement.

## Academic Information

- Module: CI6330 – Mobile Application Development
- Coursework: Coursework 2
- Project: FoodExpress
- Developer: R. Venujan

## Future Improvements

- Online payment integration
- Live delivery tracking
- Restaurant administration dashboard
- Push notifications
- Persistent shopping cart
- Server-side order price validation

## Acknowledgements

Flutter, Firebase and Provider documentation were used
during development. Food photographs were sourced from
Unsplash.
