# mapagu_mobprog

Laboratory Activity 1A: File Structuring | Design Pattern
Name: Joshua Mapagu  |  Section: INF243

A Facebook-like newsfeed built in Flutter. The goal is file structuring,
not the feed itself.

## Project structure

```
mapagu_mobprog/
|-- assets/
|   |-- fonts/
|   |-- icons/
|   |-- images/        (post_image.jpg, avatar_me.png, avatar_classmate.png)
|-- lib/
|   |-- screens/
|   |   |-- home_screen.dart       (app bar + bottom navigation)
|   |   |-- newsfeed_screen.dart   (Post model + list of posts)
|   |   |-- notification_screen.dart
|   |   |-- profile_screen.dart    (profile header + Posts/About/Photos tabs)
|   |-- widgets/
|   |   |-- custom_text.dart       (reusable text, DRY)
|   |   |-- post_card.dart         (reusable feed/profile post)
|   |   |-- custom_info.dart       (notification/about card)
|   |   |-- custom_button.dart
|   |-- constants.dart             (colors)
|   |-- main.dart                  (ScreenUtilInit 360x690, routes /home, /newsfeed)
|-- pubspec.yaml                   (flutter_screenutil ^5.9.3, provider ^6.1.5)
|-- README.md
```

The working project folder has not been renamed.

## Run it

```
flutter pub get
flutter run
```

## Enhancements

1. **Image area as a widget** - `_PostImage` uses `Image.asset`.
2. **Profile avatar** - `_Avatar` uses `CircleAvatar` with an `AssetImage`.
3. **Widget-based Like / Comment / Share** - `_ActionButton` (InkWell + Icon + CustomText).
   Like toggles blue and the like count goes up/down.
4. **Profile tab** - the bottom navigation opens a profile with a cover photo,
   profile picture, Joshua Mapagu's name, follower/following totals, Follow and
   Message buttons, and Posts, About, and Photos tabs.
5. **Reusable profile post** - the Posts tab reuses `PostCard`, the renamed
   newsfeed widget, rather than building a separate post layout.
6. **About and Photos** - About contains a short student bio and Photos uses a
   three-column `GridView` of the included images.
7. **Flexible image sources** - newsfeed posts and notifications accept asset
   paths or network URLs. Empty values and failed loads show a neutral avatar
   or image placeholder rather than a broken image.

## Lab discussion

**How did I integrate widgets into another screen?** The profile screen imports
and reuses `PostCard`, `CustomInfo`, and `CustomButton`, just as the home screen
composes the newsfeed and notification screens. Each screen supplies its data
through widget constructor parameters, keeping the display reusable.

**What challenges did I encounter, and how did I address them?** The profile
needed its own navigation destination while retaining the existing feed and
notifications. I added it as a third page in the existing `IndexedStack`.
Making images optional also means handling empty paths and failed requests;
the widgets select an asset or URL and show an icon/placeholder if neither can
be loaded.

## Lab 3 branches

- `lab_act3A`: profile screen, profile navigation, and the renamed widgets.
- `lab_act3B`: image-source handling, profile post/about/photos enhancements,
  and this discussion.
