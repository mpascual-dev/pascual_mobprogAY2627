# Connectly – Laboratory Activity 2A: List Widgets

**Project folder:** `pascual_mobprog`  
**App name:** Connectly  
**Course:** Mobile Programming

## Project overview

Connectly is a Flutter social media application that builds on the Lab 1A project. It keeps the familiar social-newsfeed layout while adding a scrollable notifications screen, reusable widgets, dynamic navigation titles, and additional bottom-navigation destinations.

## Implemented features

- **Dynamic newsfeed:** Displays 10 posts using a `Post` model and `ListView.builder`.
- **Post details:** Each post has an author, date, text, like count, and profile image. The post image is optional, so posts without an image do not display an empty image area.
- **Like interaction:** Pressing Like updates that post's count using `setState`.
- **Notifications:** Displays 20 notification records through `ListView.separated`, with a divider between rows.
- **Reusable notification widget:** `lib/widgets/notification.dart` displays the person's name, posted item, and description using the existing `CustomText` widget.
- **Dynamic AppBar:** The title changes based on the selected bottom-navigation destination.
- **Expanded navigation:** Home, Friends, Create, Alerts, and Profile are included. Friends, Create, and Profile currently display placeholder screens.
- **App identity and palette:** The app is named Connectly. Its teal, navy, and light-neutral colors are defined in `lib/constants.dart`.
- **Localization setup:** The app uses the `material_ui` package consistently across its widgets so the Material components share the same localization environment.

## Laboratory Activity 2A – Discussion

I managed the posts and notifications efficiently by storing their information in lists and displaying each item with a reusable widget. For the newsfeed, I used a `Post` model with the author's name, date, post text, number of likes, profile image, and an optional post image. I stored 10 posts in a list and used `ListView.builder` to display them. This allowed me to reuse the `NewsFeedCard` widget instead of writing the same layout for every post. I also used `setState` so the like count changes when the Like button is tapped.

For the notifications, I created a `NotificationItem` model and stored 20 notification entries in a list. I used `ListView.separated` to make the screen scrollable and add a divider between each notification. I created a separate `Notification` widget to display the name, posted item, and description. I reused the existing `CustomText` widget to keep the text styling consistent and reduce repeated code.

I completed the enhancements by adding 10 posts and 20 notifications, assigning a date to every post, and making post images optional. I connected the Notifications screen to the bottom navigation, added Friends, Create, and Profile destinations, and made the AppBar title change according to the selected tab. I also changed the app name to Connectly and placed the color values in `AppColors` inside `constants.dart`.

One challenge was displaying many posts and notifications without causing a screen overflow. I addressed this by using `ListView.builder` for the newsfeed and `ListView.separated` for notifications instead of placing all the rows in a regular `Column`. Another challenge was a Material localization runtime error caused by mixing widgets imported from different Material libraries. I addressed this by using `package:material_ui/material_ui.dart` consistently throughout the app, avoiding a mix of the legacy Flutter Material library and the replacement Material package. This gives the app a consistent widget tree and provides the localization data required by the AppBar and BottomNavigationBar.
## Laboratory Activity 3A – Discussion

In this laboratory activity, I was able to apply the concepts and techniques discussed in class by developing and implementing the required features of the application. Through this activity, I gained a better understanding of how the different components of the application work together.

I also encountered some challenges during the development process, particularly in organizing the code, configuring the necessary components, and resolving errors. I addressed these issues by reviewing my code, checking the project structure, and testing the application.

Overall, this activity helped me improve my programming skills, understand the development process better, and gain more experience in building applications using Flutter.

## Project structure

```text
Lab 2/
│
├── android/
├── ios/
├── linux/
├── macos/
├── web/
├── windows/
│
├── assets/
│   ├── images/
│   │   ├── profile_mherylle.png
│   │   ├── profile_iris.png
│   │   ├── profile_image.jpeg
│   │   ├── post_image.png
│   │   └── weekend_img.png
│   │
│   └── icons/
│
├── lib/
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── newsfeed_screen.dart
│   │   ├── notification_screen.dart
│   │   └── profile_screen.dart
│   │
│   ├── widgets/
│   │   ├── custom_buttom.dart
│   │   ├── custom_info.dart
│   │   ├── custom_text.dart
│   │   └── post_card.dart
│   │
│   ├── constants.dart
│   └── main.dart
│
├── test/
│   └── widget_test.dart
│
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
├── .gitignore
└── README.md
```

## Run the application

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

To run in Chrome:

```bash
flutter run -d chrome
```

To run on an Android emulator, start a virtual device in Android Studio first, then check its ID:

```bash
flutter emulators
flutter devices
flutter run -d <device-id>
```

## Git submission

Create and push the Lab 2A branch:

```bash
git checkout -b lab_act2
git add .
git commit -m "lab_act2"
git push origin lab_act2
```

## Submission checklist

- [ ] README.md includes the Lab 2A discussion.
- [ ] Before-enhancement screenshot is included in the submission.
- [ ] After-enhancement screenshot is included in the submission.
- [ ] GitHub repository link is submitted.
- [ ] Changes are pushed to the `lab_act2` branch.
