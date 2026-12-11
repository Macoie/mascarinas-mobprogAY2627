import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';
import 'post_actions.dart';
import '../screens/detail_screen.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? postImage;
  final String? profileImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    String? postImage,
    String? imageUrl,
    String? profileImage,
    String? profileImageUrl,
    required this.date,
  }) : postImage = imageUrl ?? postImage,
       profileImage = profileImageUrl ?? profileImage;

  ImageProvider? _image(String? source) {
    final path = source?.trim();
    if (path == null || path.isEmpty) return null;
    final scheme = Uri.tryParse(path)?.scheme;
    if (scheme == 'http' || scheme == 'https') return NetworkImage(path);
    return AssetImage(path);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),

      // Lab 4A — Enhancement 1: Make the post card tappable.
      child: InkWell(
        onTap: () {
          // Open the detail screen with this post's author, text, and images.
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => DetailScreen(
                userName: userName,
                postContent: postContent,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: postImage ?? '',
                profileImageUrl: profileImage ?? '',
              ),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 18,
                    foregroundImage: _image(profileImage),
                    child: const Icon(Icons.person),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomText(
                            text: date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(15),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),

              // Post content
              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),

              if (_image(postImage) case final provider?)
                Image(
                  image: provider,
                  width: double.infinity,
                  fit: BoxFit.fitWidth,
                  errorBuilder: (_, error, stack) =>
                      const Icon(Icons.broken_image_outlined),
                ),

              // Existing Like and Comment controls from Lab 1.
              PostActions(initialLikes: numOfLikes),
            ],
          ),
        ),
      ), // Lab 4A — Enhancement 1: End of the tappable area.
    );
  }
}

typedef NewsFeedCard = PostCard;
