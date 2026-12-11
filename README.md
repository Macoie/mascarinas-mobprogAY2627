# mascarinas_mobprog

A new Flutter project.

## Laboratory Discussion

During this laboratory activity, I learned how to create and configure a Flutter project using Visual Studio Code. I started by creating a new Flutter project using the Empty Application template and followed the required naming conventions.

I also learned how to select a device or emulator to run and test my Flutter application. One of the challenges I encountered was configuring the Flutter development environment and making sure that the necessary tools and dependencies were properly installed.

The problems I encountered were complicated, and they required searching for solutions to fix them.

## Lab Activity 1 – Newsfeed Enhancements

1. Optional post images

I added an optional `postImage` parameter to `NewsFeedCard` in `newsfeed_card.dart`. I used `if (postImage != null)` to check whether the post included an image path. For Rex Lapis’s post, I provided the path to the fireworks artwork, and `Image.asset()` displayed it below his caption. For Venti’s post, I left out `postImage`, so the Like and Comment buttons appeared directly below his message. This allowed me to use the same card layout for both posts.

2. Profile pictures

I added a separate `profileImage` parameter and used `CircleAvatar` to display each character’s portrait beside their name. This allowed Venti to have a profile picture even though his post was text-only. I stored the pictures in `assets/images/` and registered the folder in `pubspec.yaml` so Flutter could load them.

3. Like and Comment buttons

I created a reusable `PostActions` widget in `post_actions.dart`. Each post kept track of its own likes and comments. Tapping Like added one to the post’s count, and tapping it again returned the count to its starting value. Tapping Comment opened a text field, and each submitted comment appeared in a rounded bubble under the selected post.

## Lab Activity 2

For Lab Activity 2A, I updated my Flutter app, InTeyvat, to show 10 posts and 20 notifications. I stored the details in lists so I could add new entries without writing the same layout each time. Each post had its own date and like count. Venti’s post showed only text, while Rex Lapis’s post also showed a picture.

One challenge was making the title match the tab I opened. I fixed this by using the selected tab to update the title when I tapped an icon or swiped between Home, Notifications, and Profile. I also chose navy, violet, and peach (UXITANCE 4 in Color Palette Sample). This is so that i can match the color with the actual game that I play which is Genshin Impact.

## Lab Activity 3

For this activity, I built my profile screen with Posts, About, and Photos tabs. I reused PostCard from the newsfeed to display wall posts, added support for local and online images with a fallback icon for missing avatars, and used GridView.builder to display my photos in two columns. One challenge was that the emulator still showed my old profile even after I created the new screen. I fixed this by replacing the old profile layout in HomeScreen with ProfileScreen(). This helped me understand how the bottom navigation connects each tab to the widget it displays.

## Lab Activity 4 

I found this activity easier than the previous labs because I could reuse the post cards and notifications I had already built. I connected both to the same detail screen and updated the Like button so tapping it again removed my like. The main issue I ran into was Venti’s profile picture showing up as a large post photo. I fixed it by passing the image through profileImageUrl, which placed it beside his name.