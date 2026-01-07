# app_crew

# 1. Project Setup Steps :

- Flutter SDK,
Dart,
Android Studio / VS Code,
Android Emulator or Physical Device,
Firebase account

- Verify Flutter setup:

   flutter doctor


- Clone the Repository git clone https://github.com/Nihalmullungal/App-crew.git

- cd project-name


- Install Dependencies:

   flutter pub get


- Firebase Configuration:
  For security reasons, Firebase configuration files are not committed.

  Please add the following files manually:

   Android: android/app/google-services.json

# 2.How to Run the App Locally

- Start an Android emulator or connect a physical device

- Install dependencies:

   flutter pub get


- Run the application:

   flutter run

# 3.Database Schema (Firestore)

### Collection: users

# Field	- Type - Description

- email - String - user's email  
- User Name - String - user name  
- User id - String - user id  

Purpose:

- Fetch and display the user’s name

### Collection: notes

Stores notes created by users and supports full CRUD operations.


- Content - String - Content Typed by user

- Created_At - String (formatted as dd-MM-yyyy HH-mm-ss) - Time which Content is created by user  

- Title - String - Title Typed by user

- Updated_At - String (formatted as dd-MM-yyyy HH-mm-ss) - Time which Content is last updated by user 

- User_id - String - user id which will get on the time of account creation,and Notes are filtered using userId to ensure users only access their own notes

Purpose:

- Create, read, update, and delete user notes

- Each note is associated with a specific user

# 4.Authentication Approach

- Firebase Authentication is used

- Email & Password authentication implemented

- Users can register using any valid email address.
To ensure the email belongs to the user, the application sends an email verification link.
Only verified users are allowed to log in to the application.


# 5. Any assumptions or trade-offs made

## Assumptions

- Users will have a stable internet connection

- Users will not need offline access

- Duplicate email registrations are prevented.
Users attempting to sign up with an existing email are redirected to the sign-in screen.

## Trade-offs

- UI design was kept minimal to focus on functionality
- Offline support was not implemented
- Implemented basic error handling instead of detailed edge-case handling
- `createdAt` and `updatedAt` are stored as formatted strings instead of Firestore timestamps for simplicity.
- In a production environment, Firestore `Timestamp` would be preferred for better querying and sorting.
